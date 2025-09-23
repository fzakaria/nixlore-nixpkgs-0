From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia: System no longer boots after update, missing kernel modules
Date: Tue, 23 Sep 2025 17:14:49 +0000
Message-ID: <445092.c3324900023@nixpkgs.nixlore.dev>
In-Reply-To: <445092@nixpkgs.nixlore.dev>
References: <445092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445092#issuecomment-3324900023
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try to add `services.xserver.videoDrivers = ["nvidia"];`
