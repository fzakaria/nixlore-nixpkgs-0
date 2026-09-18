From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmlstarlet: 1.6.1 -> 1.7.0
Date: Fri, 18 Sep 2026 15:49:17 +0000
Message-ID: <564063.c5732504173@nixpkgs.nixlore.dev>
In-Reply-To: <564063@nixpkgs.nixlore.dev>
References: <564063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564063#issuecomment-5732504173
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think download or patch is neccesary just for some doc files few people will read. But that build flag does raise an eyebrow when you read it, which is why I think adding a code comment describing the situation is nice to have. Something simple like `# requires network` is more than sufficient
