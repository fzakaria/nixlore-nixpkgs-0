From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: start vconsole-setup service after local-fs.target
Date: Mon, 04 Aug 2025 10:56:13 +0000
Message-ID: <430883.c3150112700@nixpkgs.nixlore.dev>
In-Reply-To: <430883@nixpkgs.nixlore.dev>
References: <430883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430883#issuecomment-3150112700
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JaKooLit you may consider [disabling the masking](https://github.com/NixOS/nixpkgs/issues/312452#issuecomment-2320993345) and use this fix in your configuration.
