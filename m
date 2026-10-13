From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chatgpt: validate artifacts and write update metadata atomically
Date: Tue, 13 Oct 2026 17:25:30 +0000
Message-ID: <573416.c6151262018@nixpkgs.nixlore.dev>
In-Reply-To: <573416@nixpkgs.nixlore.dev>
References: <573416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573416#issuecomment-6151262018
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we need this level of defensive checks here.

nixpkgs update scripts aren't fully automated or unattended, and updates are still reviewed. I don't think the added complexity is justified for these edge cases. I'd rather keep the updater simple and maintainable, so I'll close this.
