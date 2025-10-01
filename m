From: "dmitriiStepanidenko" <dmitriiStepanidenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surrealist: 3.2.4 -> 3.6.1
Date: Wed, 01 Oct 2025 17:44:24 +0000
Message-ID: <439262.c3357432468@nixpkgs.nixlore.dev>
In-Reply-To: <439262@nixpkgs.nixlore.dev>
References: <439262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439262#issuecomment-3357432468
X-GitHub-Login: dmitriiStepanidenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bun install works only for the current host architecture, so node_modules hashes should be different for each architecture :(

I wasn't able to find a way to solve this problem in a better way
