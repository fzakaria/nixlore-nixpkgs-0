From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: 4.20.8 -> 4.22.3
Date: Fri, 15 Aug 2025 13:28:25 +0000
Message-ID: <433796.c3191503467@nixpkgs.nixlore.dev>
In-Reply-To: <433796@nixpkgs.nixlore.dev>
References: <433796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433796#issuecomment-3191503467
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the cross passthru test still fails for me:
```
[261/261] Linking bin/default/third_party/heimdal_build/compile_et
[262/277] Processing HEIMDAL_HEIM_ERR_ET: third_party/heimdal/lib/base/heim_err.et third_party/heimdal_build/et_compile_wrapper.sh -> bin/default/third_party/heimdal/lib/base/heim_err.c bin/default/third_party/heimdal/lib/base/heim_err.h
[263/277] Processing HEIMNTLM_ET: third_party/heimdal/lib/ntlm/ntlm_err.et third_party/heimdal_build/et_compile_wrapper.sh -> bin/default/third_party/heimdal/lib/ntlm/ntlm_err.c bin/default/third_party/heimdal/lib/ntlm/ntlm_err.h
[264/277] Processing HEIMDAL_HDB_ERR_ET: third_party/heimdal/lib/hdb/hdb_err.et third_party/heimdal_build/et_compile_wrapper.sh -> bin/default/third_party/heimdal/lib/hdb/hdb_err.c bin/default/third_party/heimdal/lib/hdb/hdb_err.h
[265/277] Processing HEIMDAL_NEGOEX_ERR_ET: third_party/heimdal/lib/gssapi/spnego/negoex_err.et third_party/heimdal_build/et_compile_wrapper.sh -> bin/default/third_party/heimdal/lib/gssapi/spnego/negoex_err.c bin/default/third_party/heimdal/lib/gssapi/spnego/negoex_err.h
[266/277] Processing HEIMDAL_GKRB5_ERR_ET: third_party/heimdal/lib/gssapi/krb5/gkrb5_err.et third_party/heimdal_build/et_compile_wrapper.sh -> bin/default/third_party/heimdal/lib/gssapi/krb5/gkrb5_err.c bin/default/third_party/heimdal/lib/gssapi/krb5/gkrb5_err.h
[267/277] Processing HEIMDAL_KRB5_ERR_ET: third_party/heimdal/lib/krb5/krb5_err.et third_party/heimdal_build/et_compile_wrapper.sh -> bin/default/third_party/heimdal/lib/krb5/krb5_err.c bin/default/third_party/heimdal/lib/krb5/krb5_err.h
[268/277] Processing HEIMDAL_KRB_ERR_ET: third_party/heimdal/lib/krb5/krb_err.et third_party/heimdal_build/et_compile_wrapper.sh -> bin/default/third_party/heimdal/lib/krb5/krb_err.c bin/default/third_party/heimdal/lib/krb5/krb_err.h
[269/277] Processing HEIMDAL_K524_ERR_ET: third_party/heimdal/lib/krb5/k524_err.et third_party/heimdal_build/et_compile_wrapper.sh -> bin/default/third_party/heimdal/lib/krb5/k524_err.c bin/default/third_party/heimdal/lib/krb5/k524_err.h
[270/277] Processing HEIMDAL_K5E1_ERR_ET: third_party/heimdal/lib/krb5/k5e1_err.et third_party/heimdal_build/et_compile_wrapper.sh -> bin/default/third_party/heimdal/lib/krb5/k5e1_err.c bin/default/third_party/heimdal/lib/krb5/k5e1_err.h
[271/277] Processing HEIMDAL_KX509_ERR_ET: third_party/heimdal/lib/krb5/kx509_err.et third_party/heimdal_build/et_compile_wrapper.sh -> bin/default/third_party/heimdal/lib/krb5/kx509_err.c bin/default/third_party/heimdal/lib/krb5/kx509_err.h
[272/277] Processing ../heimdal/lib/asn1/der-protos.h: third_party/heimdal/lib/asn1/der_get.c third_party/heimdal/lib/asn1/der_put.c third_party/heimdal/lib/asn1/der_free.c third_party/heimdal/lib/asn1/der_format.c third_party/heimdal/lib/asn1/der_length.c third_party/heim>
[273/277] Processing ../heimdal/lib/asn1/der-private.h: third_party/heimdal/lib/asn1/der_get.c third_party/heimdal/lib/asn1/der_put.c third_party/heimdal/lib/asn1/der_free.c third_party/heimdal/lib/asn1/der_format.c third_party/heimdal/lib/asn1/der_length.c third_party/hei>
/build/samba-4.22.3/bin/compile_et: line 2: syntax error: unterminated quoted string

/build/samba-4.22.3/bin/compile_et: line 2: syntax error: unterminated quoted string

/build/samba-4.22.3/bin/compile_et: line 2: syntax error: unterminated quoted string

/build/samba-4.22.3/bin/compile_et: line 2: syntax error: unterminated quoted string

/build/samba-4.22.3/bin/compile_et: line 2: syntax error: unterminated quoted string

/build/samba-4.22.3/bin/compile_et: line 2: syntax error: unterminated quoted string

/build/samba-4.22.3/bin/compile_et: line 2: syntax error: unterminated quoted string

/build/samba-4.22.3/bin/compile_et: line 2: syntax error: unterminated quoted string

/build/samba-4.22.3/bin/compile_et: line 2: syntax error: unterminated quoted string

/build/samba-4.22.3/bin/compile_et: line 2: syntax error: unterminated quoted string

updating /build/samba-4.22.3/bin/default/third_party/heimdal/lib/asn1/der-protos.h

updating /build/samba-4.22.3/bin/default/third_party/heimdal/lib/asn1/der-private.h

Waf: Leaving directory `/build/samba-4.22.3/bin/default'
Build failed
 -> task in 'HEIMDAL_NEGOEX_ERR_ET' failed with exit status 1 (run with -v to display more information)
 -> task in 'HEIMDAL_HDB_ERR_ET' failed with exit status 1 (run with -v to display more information)
 -> task in 'HEIMDAL_HEIM_ERR_ET' failed with exit status 1 (run with -v to display more information)
 -> task in 'HEIMDAL_KRB_ERR_ET' failed with exit status 1 (run with -v to display more information)
 -> task in 'HEIMDAL_GKRB5_ERR_ET' failed with exit status 1 (run with -v to display more information)
 -> task in 'HEIMDAL_KX509_ERR_ET' failed with exit status 1 (run with -v to display more information)
 -> task in 'HEIMDAL_K524_ERR_ET' failed with exit status 1 (run with -v to display more information)
 -> task in 'HEIMDAL_K5E1_ERR_ET' failed with exit status 1 (run with -v to display more information)
 -> task in 'HEIMNTLM_ET' failed with exit status 1 (run with -v to display more information)
 -> task in 'HEIMDAL_KRB5_ERR_ET' failed with exit status 1 (run with -v to display more information)
 ```

I suspect this broke because the heimdal patch was removed? Not sure
