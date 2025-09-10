From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] EDHM-UI: init at 3.0.46
Date: Wed, 10 Sep 2025 23:11:51 +0000
Message-ID: <440557.c3276807053@nixpkgs.nixlore.dev>
In-Reply-To: <440557@nixpkgs.nixlore.dev>
References: <440557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440557#issuecomment-3276807053
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please inspect what is actually being distributed.
`edhm-ui-v3-linux-x64\resources\data\HORIZ\HORIZ_EDHM-v1.52.b.zip\` 
and
`edhm-ui-v3-linux-x64\resources\data\ODYSS\ODYSS_EDHM-v21.00.zip\`
has multiple DLLs that are found under System32, probably to override them. My guess is they are patched in some way.
