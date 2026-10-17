From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: reject unprivileged container runs early (plus docs)
Date: Sat, 17 Oct 2026 17:02:45 +0000
Message-ID: <575323.c6237207108@nixpkgs.nixlore.dev>
In-Reply-To: <575323@nixpkgs.nixlore.dev>
References: <575323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575323#issuecomment-6237207108
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tfc Do you mean both python changes are not necessary? I think there are two issues here: 1) assertion / error form; 2) the fact we have to set up the env, wait for X11 etc. before telling the caller that it won't work. I think (1) is a matter of taste but (2) is generally a good idea. wdyt
