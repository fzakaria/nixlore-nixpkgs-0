From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] botan2: drop
Date: Fri, 24 Oct 2025 12:55:17 +0000
Message-ID: <446190.c3443025087@nixpkgs.nixlore.dev>
In-Reply-To: <446190@nixpkgs.nixlore.dev>
References: <446190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446190#issuecomment-3443025087
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so keeping the versioned naming makes senseto me here.

I don't have a strong opinion on this. Arch and Debian both call the 3.x package just `botan` so we would be in good company.

The biggest argument for me for keeping `botan3` is to reduce the diff size.

In any case we should keep an alias around. Relying on the name `botan3` shouldn't  be a hard failure.
