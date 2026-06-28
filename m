From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] appimageTools: allow `override` and `overrideAppImage`
Date: Sun, 28 Jun 2026 00:32:25 +0000
Message-ID: <536109.c4823351913@nixpkgs.nixlore.dev>
In-Reply-To: <536109@nixpkgs.nixlore.dev>
References: <536109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536109#issuecomment-4823351913
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason `extendMkDerivation` exists is to try and get rid of ad-hoc override implementations. `overridePythonAttrs` and friends will hopefully be deprecated sometime in the future. 
https://github.com/NixOS/nixpkgs/pull/498806
