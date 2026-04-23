From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.fetchCargoVendor: set a custom User-Agent
Date: Thu, 23 Apr 2026 13:27:59 +0000
Message-ID: <512735.c4304757303@nixpkgs.nixlore.dev>
In-Reply-To: <512735@nixpkgs.nixlore.dev>
References: <512735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512735#issuecomment-4304757303
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now we can copy the Python file, fix the user agent in only one of them, and use that one in the FOD. That should avoid rebuilds and can be cleaned up on `staging`.
