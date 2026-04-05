From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI rebuild guard should use a blocking review
Date: Sun, 05 Apr 2026 17:07:57 +0000
Message-ID: <506642.c4189205600@nixpkgs.nixlore.dev>
In-Reply-To: <506642@nixpkgs.nixlore.dev>
References: <506642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506642#issuecomment-4189205600
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not low-permission, unfortunately: because we want the reviews to block merging unless dismissed, the app needs "contents: write" permissions. (The app tokens, however, do not.)
