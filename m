From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ratspeak: init at 1.0.25
Date: Fri, 31 Jul 2026 15:43:54 +0000
Message-ID: <547494.r4829992595@nixpkgs.nixlore.dev>
In-Reply-To: <547494@nixpkgs.nixlore.dev>
References: <547494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547494#pullrequestreview-4829992595
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested the app successfully.

https://github.com/user-attachments/assets/1aec8765-c215-4be5-bc2b-ee8cf77bfbb9

While I don't agree with the way dependencies are handled, I think it is OK as a first iteration. Ratspeak would be a very cool addition in Nix ! For a first contribution, it's really nice :)

That said, I think it would be great to report the issue upstream and ask the author (@defidude) to start using Cargo for fetching dependencies, so that we don't have to do these shenanigans during the build.

Can you please create an issue ?

Reviewed-by: drupol <drupol@users.noreply.github.com>
