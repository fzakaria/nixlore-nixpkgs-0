From: "fabian-thomas" <fabian-thomas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.granian
Date: Thu, 18 Dec 2025 15:04:55 +0000
Message-ID: <471641.c3670756480@nixpkgs.nixlore.dev>
In-Reply-To: <471641@nixpkgs.nixlore.dev>
References: <471641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471641#issuecomment-3670756480
X-GitHub-Login: fabian-thomas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue seems to be an expired test certificate. It was refreshed in https://github.com/emmett-framework/granian/commit/189f1bed2effb4a8a9cba07b2c5004e599a6a890, but there is no new release including that commit.
