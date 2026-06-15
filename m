From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.*: set rev to tag
Date: Mon, 15 Jun 2026 06:14:31 +0000
Message-ID: <531890.c4705078464@nixpkgs.nixlore.dev>
In-Reply-To: <531890@nixpkgs.nixlore.dev>
References: <531890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531890#issuecomment-4705078464
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any particular reason for this or just following the general rev -> tag changeover?

I think this will break providers packaged outside nixpkgs that need to use rev for untagged commits?
