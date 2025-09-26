From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Fri, 26 Sep 2025 20:49:18 +0000
Message-ID: <446307.c3340484227@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3340484227
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I added my changes for now.

The only option which I currently have is `services.crowdsec.enable = true;`.
However, I'm getting the following error after restarting the service:

https://github.com/user-attachments/assets/98d21a68-a3f8-4453-83d2-7edd612ce029

and I'm unsure what the cause may be.

Another big change is, that there's now only `services.crowdsec.settings` which combines the stuff from `services.crowdsec.localConfig` and `services.crowdsec.settings`.

@nicomem may I ask if you can try out my branch if it fixes https://github.com/NixOS/nixpkgs/issues/445342 for you? Do you get the same error as I do?
