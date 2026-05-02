From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/incus: gate bucket support since it requires insecure minio
Date: Sat, 02 May 2026 10:14:47 +0000
Message-ID: <514811.c4363570420@nixpkgs.nixlore.dev>
In-Reply-To: <514811@nixpkgs.nixlore.dev>
References: <514811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514811#issuecomment-4363570420
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I faced 
`       error: A definition for option virtualisation.incus.bucketSupport' is not of type boolean'. Definition values: null`
And came here.
For my curiosity, why in this case did you not add a warning or error with an explanatory message on what's happening for the user.
(something like `lib.asserts.assertMsg  (lib.versionAtLeast config.system.stateVersion "26.11" && virtualisation.incus.bucketSupport) "please disable this as it is insecure" false`)
