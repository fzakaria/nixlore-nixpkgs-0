From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fosrl-pangolin: No write permissions in the `.next` dir
Date: Fri, 10 Jul 2026 09:47:13 +0000
Message-ID: <538346.c4934084041@nixpkgs.nixlore.dev>
In-Reply-To: <538346@nixpkgs.nixlore.dev>
References: <538346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538346#issuecomment-4934084041
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've spent some time looking around and it looks like the directory gets made with no write permissions by pangolin itself. Tried `UMask` in `serviceConfig` and `chmod` in `ExecStartPre`, but didn't work. I'll get in touch with upstream. 

cc @water-sucks
