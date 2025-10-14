From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.05] nixos/ups: remove Slice from UPS shutdown service
Date: Tue, 14 Oct 2025 21:52:15 +0000
Message-ID: <452019.c3403737536@nixpkgs.nixlore.dev>
In-Reply-To: <452019@nixpkgs.nixlore.dev>
References: <452019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452019#issuecomment-3403737536
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on my system -- PASS. (UPS successfully killed power ~17 seconds after PC shut down and came back up when power was re-applied. Before this PR the UPS would just drain the battery, and if power would come back on before the battery was fully drained, the PCs wouldn't come back up.)
