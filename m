From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fancontrol: harden systemd service
Date: Sun, 31 Aug 2025 13:16:22 +0000
Message-ID: <438772.c3240140748@nixpkgs.nixlore.dev>
In-Reply-To: <438772@nixpkgs.nixlore.dev>
References: <438772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438772#issuecomment-3240140748
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi, I use fancontrol quite extensively on my system as it gives me the ability to control fan speeds based on my gpu temperatures. I have another systemd service which calls nvidia-smi to achieve this and i write the temperature to /tmp/nvidia-temp.

Anyways, I have suspicion that this PR will stop my use case from working as its not listed in the allowed paths. Is there some chance we could have an extra option to list more paths which the service should have access to?

My fancontrol config is here so you can see my usecase: https://gitlab.com/fazzi/nixohess/-/blob/main/hosts/fazziPC/fancontrol.nix
