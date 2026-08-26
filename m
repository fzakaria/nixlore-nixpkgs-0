From: "Lunkentuss" <Lunkentuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfctl: init at 0.16.5
Date: Wed, 26 Aug 2026 20:12:47 +0000
Message-ID: <447549.c5430561261@nixpkgs.nixlore.dev>
In-Reply-To: <447549@nixpkgs.nixlore.dev>
References: <447549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447549#issuecomment-5430561261
X-GitHub-Login: Lunkentuss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please make sure to squash your commits

I have now done this and the following:

- Updated to the latest version
- Use `wrapProgram` instead of subsistuteInPlace for using nixpkgs kubectl
- Fix vetting errors in CI pipeline
