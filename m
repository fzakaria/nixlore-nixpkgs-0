From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop: fails to start from master (c87bac051e49) with missing module
Date: Tue, 24 Feb 2026 19:22:44 +0000
Message-ID: <492121.c3954248759@nixpkgs.nixlore.dev>
In-Reply-To: <492121@nixpkgs.nixlore.dev>
References: <492121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492121#issuecomment-3954248759
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your logs show signal version 7.89 but both stable and unstable have 7.90. You are using an older commit that is still affected by this issue.
