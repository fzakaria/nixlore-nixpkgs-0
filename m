From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/beszel.agent: Default service unit hardening interferes with Intel iGPU monitoring
Date: Thu, 09 Apr 2026 12:11:41 +0000
Message-ID: <508301.c4214100792@nixpkgs.nixlore.dev>
In-Reply-To: <508301@nixpkgs.nixlore.dev>
References: <508301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508301#issuecomment-4214100792
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the helpful remarks!

Having senSetting `DeviceAllow` would be a bit tricky, since each systemsible default values for `DeviceAllow` would be a bit complicated, since each system behaves differently in that regard... `PrivateDevices = lib.mkForce false;` should be enough in most cases tho. Can you test if it works like that?

If not, we would have to look into creating separate gpu options to allow finer adjustments to the settings!
