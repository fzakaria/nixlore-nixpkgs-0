From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: segfaulting
Date: Fri, 17 Apr 2026 03:15:31 +0000
Message-ID: <448456.c4265024597@nixpkgs.nixlore.dev>
In-Reply-To: <448456@nixpkgs.nixlore.dev>
References: <448456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448456#issuecomment-4265024597
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into the crash again on loading a project (not sure when it started, haven’t used Resolve in a bit). Since I have dual AMD & Nvidia GPUs, and want to use only the Nvidia GPU for Resolve, I found that I could launch with `ROCR_VISIBLE_DEVICES=` (no value) to avoid the crash.
