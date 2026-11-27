From: "TheKK" <TheKK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.itk: fix build with swig >= 4.5.0
Date: Fri, 27 Nov 2026 04:01:16 +0000
Message-ID: <593451.c7209454335@nixpkgs.nixlore.dev>
In-Reply-To: <593451@nixpkgs.nixlore.dev>
References: <593451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593451#issuecomment-7209454335
X-GitHub-Login: TheKK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll do some survey to see why it could be built with python 3 before. I can't tell if the version of SWIG affects files like `Modules/Bridge/NumPy/include/itkPyBuffer.hxx` as well since they do not look like SWIG interface file. And not sure is it safe to replace `PyInt_AsLong` in them directly.
