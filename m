From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion about auto-updating packages
Date: Thu, 04 Dec 2025 13:03:13 +0000
Message-ID: <467806.c3612155766@nixpkgs.nixlore.dev>
In-Reply-To: <467806@nixpkgs.nixlore.dev>
References: <467806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467806#issuecomment-3612155766
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mhm. Adding a stub could potentially slow down bots like r-ryantm because they now have to go through the script instead of just updating it in-place? i.e. I am not sure if passing GITHUB_TOKEN to updateScript is implemented in that bot. So this needs to be checked to make sure we are not regressing anything.
