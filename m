From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libreoffice-fresh: 25.8.2.2 -> 26.2.1.2, libreoffice-still: 25.2.6.2 -> 25.8.5.2, libreoffice-collabora: 25.04.1-1 -> 25.04.9-4
Date: Fri, 03 Apr 2026 06:51:01 +0000
Message-ID: <502046.c4182196488@nixpkgs.nixlore.dev>
In-Reply-To: <502046@nixpkgs.nixlore.dev>
References: <502046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502046#issuecomment-4182196488
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
subsequent_filters_test4.cxx:310:Assertion
Test name: testChartImportXLS::TestBody
```
```
subsequent_filters_test3.cxx:684:Assertion
Test name: testXLSDefColWidth::TestBody
```
I think also
```
testTdf105093::TestBody
```
in 
```
CppunitTest/vcl_pdfexport.test
```
due to missing PipeWire daemon.
And same for 
```
testTdf53970::TestBody
```
in
```
CppunitTest/sd_export_tests-ooxml2.test
```
and for 
```
SdSVGFilterTest::testSVGExportEmbeddedVideo
```
in 
```
CppunitTest/sd_svg_export_tests.test
```
and
```
testLoopingFromAnimation::TestBody
```
in
```
CppunitTest/sd_filter_eppt.test
```
and
```
testVideoSnapshot::TestBody
```
in
```
CppunitTest/svx_unit.test
```
and 
```
testVideoSnapshot::TestBody
```
in
```
CppunitTest/xmloff_draw.test
```
and
```
testLoopingFromAnimation::TestBody
```
in
```
CppunitTest/slideshow_engine.test
```
