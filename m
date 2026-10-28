From: "dstengele" <dstengele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bookorbit-read-aloud-worker: init at 3.6.0
Date: Wed, 28 Oct 2026 21:50:04 +0000
Message-ID: <580030.c6481543792@nixpkgs.nixlore.dev>
In-Reply-To: <580030@nixpkgs.nixlore.dev>
References: <580030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580030#issuecomment-6481543792
X-GitHub-Login: dstengele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the docs, the worker needs to have access to the Bookorbit state directory: https://bookorbit.app/creating-a-read-aloud/#natively-for-apple-silicon:~:text=The%20worker%20must%20see%20book%20files%20at%20the%20same%20absolute%20paths%20as%20the%20server%2C%20and%20its%20job%20folder%20must%20be%20the%20server%E2%80%99s%20%3CAPP%5FDATA%5FPATH%3E%2Fread%2Daloud%2Fjobs%2E%20Point%20the%20server%20at%20it%20with%20the%20same%20token

So I don’t see any good reason to create a dedicated package.
