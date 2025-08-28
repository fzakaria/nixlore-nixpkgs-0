From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux-pam: fix platform checks for audit/logind
Date: Thu, 28 Aug 2025 07:35:40 +0000
Message-ID: <432924.c3232299649@nixpkgs.nixlore.dev>
In-Reply-To: <432924@nixpkgs.nixlore.dev>
References: <432924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432924#issuecomment-3232299649
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, somehow the `availableOn` call depends on pam due to splicing things. cc @Artturin you know splicing, do you have any idea what is going on here? I was under the impression `availableOn` should just check meta, and now it inf recs here...
