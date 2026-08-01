From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulu26: init at 26.32.13
Date: Sat, 01 Aug 2026 16:44:50 +0000
Message-ID: <548123.c5152384644@nixpkgs.nixlore.dev>
In-Reply-To: <548123@nixpkgs.nixlore.dev>
References: <548123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548123#issuecomment-5152384644
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI is failing because of the ratchet checks for structuredAttrs and strictDeps, let's see how many rebuilds it will cause if I enable it globally for zulu, not just zulu26.
