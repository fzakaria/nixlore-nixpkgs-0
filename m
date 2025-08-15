From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: start vconsole-setup service after local-fs.target
Date: Fri, 15 Aug 2025 05:37:07 +0000
Message-ID: <430883.c3190667973@nixpkgs.nixlore.dev>
In-Reply-To: <430883@nixpkgs.nixlore.dev>
References: <430883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430883#issuecomment-3190667973
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These again suggest that your root file system is broken; not very surprising if you're using an experimental one.

All I can say based on the collective reports is this isn't exclusive to Bcachefs nor every Bcachefs user experiences this. 

I don't know if we can proceed here unless anyone else provides logs. 

What triggers me is that NixOS is reproducible, and this behaviour is very deterministic with certain set of users/machine, perhaps the hardware (or hardware nixos configuration) is at play here.
