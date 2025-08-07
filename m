From: "hgl" <hgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: make withPlugins support replacements
Date: Thu, 07 Aug 2025 12:33:27 +0000
Message-ID: <430941.c3163995781@nixpkgs.nixlore.dev>
In-Reply-To: <430941@nixpkgs.nixlore.dev>
References: <430941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430941#issuecomment-3163995781
X-GitHub-Login: hgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This implementation is simpler because it's not very strict: when a replacement is specified, the package being replaced is ignored, and only the replacement is checked.

Wonder if it's a worthwhile tradeoff?
