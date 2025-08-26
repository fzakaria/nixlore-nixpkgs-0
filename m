From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: prevent error on token creation for Test workflow
Date: Tue, 26 Aug 2025 14:02:00 +0000
Message-ID: <437094.r3155796238@nixpkgs.nixlore.dev>
In-Reply-To: <437094@nixpkgs.nixlore.dev>
References: <437094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437094#pullrequestreview-3155796238
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pesky `async` functions and not having a compiler to point out that the return value (promise) was just dropped on the floor.
