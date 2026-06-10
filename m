From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: missing build-ids for shared objects
Date: Wed, 10 Jun 2026 06:04:14 +0000
Message-ID: <530223.c4667068414@nixpkgs.nixlore.dev>
In-Reply-To: <530223@nixpkgs.nixlore.dev>
References: <530223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530223#issuecomment-4667068414
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's supposed to force Steam to redownload the runtime and client, so we can rule out disk corruption. What does `coredumpctl info` say? The full output, please.
