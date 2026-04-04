From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reapply "ci: update pinned"
Date: Sat, 04 Apr 2026 14:43:53 +0000
Message-ID: <506437.c4187216482@nixpkgs.nixlore.dev>
In-Reply-To: <506437@nixpkgs.nixlore.dev>
References: <506437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506437#issuecomment-4187216482
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps try [making a RAM disk](https://stackoverflow.com/a/47354885) with the native tools?

I'm kind of surprised we run out of room for a checkout without the full repository history, though. Isn't that well under a gigabyte?
