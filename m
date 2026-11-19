From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brave, brave-origin: CI does not request maintainers as reviewers by default
Date: Thu, 19 Nov 2026 18:13:38 +0000
Message-ID: <590481.c7017857298@nixpkgs.nixlore.dev>
In-Reply-To: <590481@nixpkgs.nixlore.dev>
References: <590481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590481#issuecomment-7017857298
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`brave` was moved out of /by-name/ when `brave-origin` was added because the two share files, and different folders under /by-name/ are not allowed to reference each-others files.
