From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anytype: 0.50.5 -> 0.52.4
Date: Fri, 28 Nov 2025 11:06:54 +0000
Message-ID: <453017.c3588893936@nixpkgs.nixlore.dev>
In-Reply-To: <453017@nixpkgs.nixlore.dev>
References: <453017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453017#issuecomment-3588893936
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do not merge. The build succeeds, but the app does not render properly. It requires protobuf 33 which is currently in staging. Building against staging should produce a working application, but I am yet to try it.
