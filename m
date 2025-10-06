From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheKafka: Deprecate 3.7 and 3.8 series
Date: Mon, 06 Oct 2025 07:56:07 +0000
Message-ID: <446610.c3370364305@nixpkgs.nixlore.dev>
In-Reply-To: <446610@nixpkgs.nixlore.dev>
References: <446610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446610#issuecomment-3370364305
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems reasonable to me. Both 3.9 (last zk compatible version) and 4.0 (first kraft-only) kafkas are present in 25.05, so this should be a safe transition point regardless of what happens during the 25.11 cycle. Thanks :)
