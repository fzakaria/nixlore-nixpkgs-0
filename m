From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] draco: move to by-name, minimize
Date: Wed, 24 Sep 2025 13:26:34 +0000
Message-ID: <440070.r3262912664@nixpkgs.nixlore.dev>
In-Reply-To: <440070@nixpkgs.nixlore.dev>
References: <440070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440070#pullrequestreview-3262912664
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good at surface level (but I haven't tested).

However, considering that I no longer have any use for draco nor tinygltf, I'm thinking of orphaning them. Would meshlab maintainers be interested in taking over, since meshlab appears to be what motivated these changes in the first place?
