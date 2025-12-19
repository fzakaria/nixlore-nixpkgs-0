From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add uki support
Date: Fri, 19 Dec 2025 21:24:55 +0000
Message-ID: <471408.c3676674928@nixpkgs.nixlore.dev>
In-Reply-To: <471408@nixpkgs.nixlore.dev>
References: <471408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471408#issuecomment-3676674928
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As UKIs can be multi profile a possible extension to this could be to put every generation and specialisation that shares a kernel and initrd into the same UKI.

Of course this would remove the ability to directly boot into a generation of choice from the firmware.
