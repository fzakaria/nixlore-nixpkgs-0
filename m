From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove aes_generic usage
Date: Mon, 30 Mar 2026 19:03:04 +0000
Message-ID: <504812.c4157446969@nixpkgs.nixlore.dev>
In-Reply-To: <504812@nixpkgs.nixlore.dev>
References: <504812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504812#issuecomment-4157446969
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is `aes_generic` an alias as @jmbaur said, or does it make luks load things unoptimally like you are saying?

Regardless, for the issue you linked, I don't think it matters for making 7.0+ work. These two approaches functionally accomplish the same thing for 7.0. If you are correct that it causes luks to load things unoptimally, then I think we need to figure out if we want to break <7.0 to make things more optimal, or use a similar approach to allow an upgrade path.
