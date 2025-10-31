From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Reimplement systemd environment
Date: Fri, 31 Oct 2025 08:38:44 +0000
Message-ID: <447729.c3471893946@nixpkgs.nixlore.dev>
In-Reply-To: <447729@nixpkgs.nixlore.dev>
References: <447729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447729#issuecomment-3471893946
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp We probably want these things to be the same between stage 2 and stage 1, and I think this is the right PR to do that in. Can you please?

Also, are we 100% sure about this? I believe this is going to affect more things, like generated units and generators themselves. I *think* those are good things, but I haven't necessarily fully thought through the consequences.
