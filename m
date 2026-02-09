From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] paperless-ngx: specify build-system, unpin django-auditlog and scikit-learn
Date: Mon, 09 Feb 2026 18:38:17 +0000
Message-ID: <488795.c3873309481@nixpkgs.nixlore.dev>
In-Reply-To: <488795@nixpkgs.nixlore.dev>
References: <488795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488795#issuecomment-3873309481
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we have to make paperless-ngx use OCRmyPDF 16 because of breaking changes: https://github.com/ocrmypdf/OCRmyPDF/blob/main/docs/release_notes.md#v1700
