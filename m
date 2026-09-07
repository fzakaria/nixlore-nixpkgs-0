From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/opentelemetry-collector: validate configs built from settings
Date: Mon, 07 Sep 2026 15:53:41 +0000
Message-ID: <559055.r5133769054@nixpkgs.nixlore.dev>
In-Reply-To: <559055@nixpkgs.nixlore.dev>
References: <559055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559055#pullrequestreview-5133769054
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

There is a slight risk this will break some systems, but this is a better default behaviour, and I think better captures the intent of the original check.

Did some grubbing through GitHub for public configs, and at least from the system configs available publicly, this is likely to affect very few systems.

Reviewed-by: jnsgruk <jnsgruk@users.noreply.github.com>
