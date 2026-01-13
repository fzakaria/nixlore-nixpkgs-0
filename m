From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: j
Date: Tue, 13 Jan 2026 23:52:41 +0000
Message-ID: <479840.c3747059214@nixpkgs.nixlore.dev>
In-Reply-To: <479840@nixpkgs.nixlore.dev>
References: <479840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479840#issuecomment-3747059214
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe gcc changed its default flags to more strict ones that fail code in the style of the J source code?

Yes, the update to GCC 15 changed the default to C23, which interprets an empty parameter list as having no parameters instead of the previously-ambiguous interpretation.

GCC 15 tracking issue: #475479
