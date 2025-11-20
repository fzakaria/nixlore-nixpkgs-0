From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verapdf: pin component versions
Date: Thu, 20 Nov 2025 10:15:03 +0000
Message-ID: <463234.c3557060390@nixpkgs.nixlore.dev>
In-Reply-To: <463234@nixpkgs.nixlore.dev>
References: <463234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463234#issuecomment-3557060390
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pom files in the repositories ([central](https://repo1.maven.org/maven2/org/verapdf/verapdf-library/1.28.2/verapdf-library-1.28.2.pom), [vera-dev](https://artifactory.openpreservation.org/artifactory/vera-dev/org/verapdf/verapdf-library/1.28.2/verapdf-library-1.28.2.pom)) pin a specific version such as `<verapdf.model.version>1.28.2</verapdf.model.version>` by default, as opposed to what is done in the [source](https://github.com/veraPDF/veraPDF-library/blob/v1.28.2/pom.xml#L75), so I think this should not be an issue.
