From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cockpit-{files,machines,podman}: init packages
Date: Thu, 04 Dec 2025 18:32:39 +0000
Message-ID: <447043.c3613770645@nixpkgs.nixlore.dev>
In-Reply-To: <447043@nixpkgs.nixlore.dev>
References: <447043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447043#issuecomment-3613770645
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to the latest versions of all the plugins. Interestingly the libosinfo error message on my test machine changed to the following circular import error:

![Image](https://github.com/user-attachments/assets/d9b1b9d7-b9b5-4ffa-a554-63e52c30c17b)

Which certainly feels like a step forward. And every single other plugin functionality works, it's just the OS list in cockpit-machines that's failing.
