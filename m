From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] security-ca: make ca bundle overrideable via internal option
Date: Fri, 03 Apr 2026 07:47:10 +0000
Message-ID: <501605.r4054691723@nixpkgs.nixlore.dev>
In-Reply-To: <501605@nixpkgs.nixlore.dev>
References: <501605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501605#pullrequestreview-4054691723
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Why don't we put the existing `cacertPackage` binding into a dedicated option instead? That should accommodate most, if not all, use-cases for advanced customization.
