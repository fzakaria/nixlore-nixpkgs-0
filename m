From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadlock-mod-manager: 0.10.1 -> 0.11.1
Date: Mon, 01 Dec 2025 19:48:28 +0000
Message-ID: <466159.c3598564199@nixpkgs.nixlore.dev>
In-Reply-To: <466159@nixpkgs.nixlore.dev>
References: <466159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466159#issuecomment-3598564199
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ill look into making an upstream change so this patch isnt necesarry anymore

this change was [actually already made](https://github.com/deadlock-mod-manager/deadlock-mod-manager/pull/146), an issue was opened for it when this package was first being added.

it uses a cli flag, the package just needs a wrapper to set it
