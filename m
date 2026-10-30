From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e57inspector: fix build
Date: Fri, 30 Oct 2026 12:28:17 +0000
Message-ID: <580946.c6522851217@nixpkgs.nixlore.dev>
In-Reply-To: <580946@nixpkgs.nixlore.dev>
References: <580946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580946#issuecomment-6522851217
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`passthru.tests` doesn't currently succeed, because of this vlm-screenshot-question that seems to expect a specific answer from the AI model. The AI model has changed its mind apparently ;-)
