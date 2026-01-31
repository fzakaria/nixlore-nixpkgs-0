From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.bridges is broken
Date: Sat, 31 Jan 2026 22:44:49 +0000
Message-ID: <483785.c3829499371@nixpkgs.nixlore.dev>
In-Reply-To: <483785@nixpkgs.nixlore.dev>
References: <483785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483785#issuecomment-3829499371
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The culprit seems to be d85d7af66b68 by bisecting. I'm not sure why, though.
