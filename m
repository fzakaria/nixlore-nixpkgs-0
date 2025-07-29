From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] windows.sdk: init at 17.14.9+36310.24.-july.2025-
Date: Tue, 29 Jul 2025 13:39:10 +0000
Message-ID: <429005.c3132588379@nixpkgs.nixlore.dev>
In-Reply-To: <429005@nixpkgs.nixlore.dev>
References: <429005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429005#issuecomment-3132588379
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The whole point is that you don't need mingw. Look at the passthru test to see how it is used. 

There are arm SDKs but they are only available in old versions. For some reason the new ones are missing bits.
