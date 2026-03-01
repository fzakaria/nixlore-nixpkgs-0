From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] edhm-ui: init at 3.0.63
Date: Sun, 01 Mar 2026 00:57:08 +0000
Message-ID: <482955.c3978753869@nixpkgs.nixlore.dev>
In-Reply-To: <482955@nixpkgs.nixlore.dev>
References: <482955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482955#issuecomment-3978753869
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, it seems like the information included from the old PR about the origins of the DLLs wasn't completely accurate, or at least isn't anymore. Instead they're from the GPLv3-licensed [3Dmigoto](https://github.com/bo3b/3Dmigoto/), specifically version 1.3.16. Two of the files (in my understanding) are full replacements, while one is an unmodified version from Microsoft that is distributed alongside the rest. I still don't think there are any licensing issues, and this doesn't affect the rest of the code. I'll push an updated version clarifying this soon.
