From: "0qln" <0qln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nuget-to-json: cannot handle custom feeds
Date: Tue, 10 Feb 2026 19:22:24 +0000
Message-ID: <439338.c3880226131@nixpkgs.nixlore.dev>
In-Reply-To: <439338@nixpkgs.nixlore.dev>
References: <439338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439338#issuecomment-3880226131
X-GitHub-Login: 0qln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, this has been dead in the water. I only really need this for dotnet projects at work, since we use the custom Azure Devops feeds there. And for that use case I just switch to Windows, because I don't have that use case in my free time and at work it's not blocking me because I have alternatives.

If you guys interested in maintaining authentication support yourself, I had made some modifications to the `nuget-to-json.sh` script that would work for `dev.azure.com` feeds, which I could provide as a starting point. I am not sure how different the GitHub packages API is however.
