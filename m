From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] migraphx: enable mlir
Date: Sat, 07 Feb 2026 18:24:00 +0000
Message-ID: <487940.c3865041087@nixpkgs.nixlore.dev>
In-Reply-To: <487940@nixpkgs.nixlore.dev>
References: <487940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487940#issuecomment-3865041087
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks! this was broken due to mismatching versions across two dependents in 6.x iirc, I failed to notice that it builds again when updating to 7.x

Will test `pkgsRocm.firefox` prior to merging.
