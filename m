From: "mbarneyjr" <mbarneyjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-cloudformation-languageserver: init at 1.12.0
Date: Wed, 29 Apr 2026 00:16:09 +0000
Message-ID: <489310.rc3157951048@nixpkgs.nixlore.dev>
In-Reply-To: <489310.rc3157944598@nixpkgs.nixlore.dev>
References: <489310@nixpkgs.nixlore.dev> <489310.rc3157944598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489310#discussion_r3157951048
X-GitHub-Login: mbarneyjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-cloudformation-languageserver/sources.json b/pkgs/by-name/aw/aws-cloudformation-languageserver/sources.json

Correct, assuming we go with the `fromSource` approach, we can remove this and the update script. I'm happy to maintain either approach
