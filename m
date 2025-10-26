From: "Kitt3120" <Kitt3120@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: segfaulting
Date: Sun, 26 Oct 2025 16:17:01 +0000
Message-ID: <448456.c3448665929@nixpkgs.nixlore.dev>
In-Reply-To: <448456@nixpkgs.nixlore.dev>
References: <448456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448456#issuecomment-3448665929
X-GitHub-Login: Kitt3120
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also pretty sure that my DaVinci broke before LunNova's PR was merged. So I am doing some bisecting on my own at the moment. I had to go so far back to find a first good commit to start from. Apparently, it was already broken in September for me. Just taking big steps, I finally found d325fb706a557c622f731022d8e6d9c871fa6229, which is from **July 19th**, to be a good commit. I am setting my entire nixpkgs to the commit, not just my ROCm stuff. So my full system is on that commit. I also delete all of DaVinci's configs, so it's a fresh start every time. I am also rebooting between switching. Going to bisect from there now.
