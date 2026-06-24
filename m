From: "sithlord48" <sithlord48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deskflow: 1.25.0 -> 1.26.0
Date: Wed, 24 Jun 2026 03:13:13 +0000
Message-ID: <503256.c4785541245@nixpkgs.nixlore.dev>
In-Reply-To: <503256@nixpkgs.nixlore.dev>
References: <503256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503256#issuecomment-4785541245
X-GitHub-Login: sithlord48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do recall seeing this on our CI once but I don't recall ever fixing it or seeing it happen again. 

The only thing i can think of here is that the I18NTests is running while the Settings test is running. Both are reading from the same file. The settings test is trying to check that the current value of the language settings is its default value but its not since the i18n test just changed it to korean. 

I think you need to run the test series.
