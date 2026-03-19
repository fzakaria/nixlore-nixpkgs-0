From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Thu, 19 Mar 2026 22:54:33 +0000
Message-ID: <500271.c4093872966@nixpkgs.nixlore.dev>
In-Reply-To: <500271@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#issuecomment-4093872966
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This came from `enableImap` defaulting to true and was why I got annoyed about the `enableProtocol` toggles and proposed yanking them.

Note that you can also use `doveconf` to normalize the old and new configuration, which makes it easier to compare them.
