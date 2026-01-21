From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add resolution option for Linux boot entries
Date: Wed, 21 Jan 2026 12:52:47 +0000
Message-ID: <480458.c3777989283@nixpkgs.nixlore.dev>
In-Reply-To: <480458@nixpkgs.nixlore.dev>
References: <480458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480458#issuecomment-3777989283
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks, this sounds great. I'm a little worried about accidental misconfiguration, have you tested whether this boots with an invalid or unsupported resolution? This is a per-entry key that you're configuring globally, a misconfiguration would affect older generations as well. We could configure it per-entry by placing the resolution in the bootspec potentially.

Invalid resolutions are ignored. If a resolution is not supported it simply picks another one.
