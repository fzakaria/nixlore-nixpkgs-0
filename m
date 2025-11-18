From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meowlnir: 0.7.0 -> 26.01
Date: Tue, 18 Nov 2025 12:00:33 +0000
Message-ID: <443460.c3547283129@nixpkgs.nixlore.dev>
In-Reply-To: <443460@nixpkgs.nixlore.dev>
References: <443460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443460#issuecomment-3547283129
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient, can you review this? Something like this should work:
`nixpkgs-review pr 443460 --extra-nixpkgs-config '{ allowInsecurePredicate = x: true; }'`
