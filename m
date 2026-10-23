From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perl5Packages.buildPerlPackage: enable strictDeps and structuredAttrs by default
Date: Fri, 23 Oct 2026 21:17:12 +0000
Message-ID: <577260.c6374912620@nixpkgs.nixlore.dev>
In-Reply-To: <577260@nixpkgs.nixlore.dev>
References: <577260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577260#issuecomment-6374912620
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think all referenced PRs together should make it pretty safe to change the builder afterwards.

Comparing CA hashes of the outputs of the packages as-is vs `${pkg}.overrideAttrs { strictDeps = true; __structuredAttrs = true; }` over all `perl5Packages` and packages that use `buildPerl*`, using all references PRs:

perl5Packages.AWSSignature4

perl5Packages.ActionCircuitBreaker

perl5Packages.ActionRetry

perl5Packages.AlgorithmAnnotate

perl5Packages.AlgorithmBackoff

perl5Packages.AlgorithmC3

perl5Packages.AlgorithmCheckDigits

perl5Packages.AlgorithmDiff

perl5Packages.AlgorithmLCSS

perl5Packages.AlgorithmMerge

perl5Packages.AlienBaseModuleBuild

perl5Packages.AlienBuild

perl5Packages.AlienBuildPluginDownloadGitLab

perl5Packages.AlienFFI

perl5Packages.AlienGMP

perl5Packages.AlienLibGumbo

perl5Packages.AlienLibxml2

perl5Packages.AlienSDL

perl5Packages.AlienTidyp

perl5Packages.AlienWxWidgets # PR https://github.com/NixOS/nixpkgs/pull/577951

perl5Packages.Alienm4 # PR https://github.com/NixOS/nixpkgs/pull/577954

perl5Packages.Alienpatch

perl5Packages.AltCryptRSABigInt

perl5Packages.AnyEvent

perl5Packages.AnyEventAIO

perl5Packages.AnyEventBDB

perl5Packages.AnyEventCacheDNS

perl5Packages.AnyEventFastPing

perl5Packages.AnyEventHTTP

perl5Packages.AnyEventI3

perl5Packages.AnyEventIRC

perl5Packages.AnyEventRabbitMQ

perl5Packages.AnyMoose

perl5Packages.AnyURIEscape

perl5Packages.ApacheAuthCookie

perl5Packages.ApacheDB # Marked as broken

perl5Packages.ApacheLogFormatCompiler

perl5Packages.ApacheSession

perl5Packages.ApacheTest

perl5Packages.AppCLI

perl5Packages.AppClusterSSH

perl5Packages.AppCmd

perl5Packages.AppConfig

perl5Packages.AppFatPacker

perl5Packages.AppFatPackerSimple

perl5Packages.AppMusicChordPro

perl5Packages.AppPackager

perl5Packages.AppSqitch

perl5Packages.AppSt

perl5Packages.AppXMLDocBookBuilder

perl5Packages.Appcpanminus

perl5Packages.Appcpm

perl5Packages.Applify

perl5Packages.Apppapersway

perl5Packages.Appperlbrew

perl5Packages.Apprainbarf

perl5Packages.ArchiveAnyLite

perl5Packages.ArchiveCpio

perl5Packages.ArchiveExtract

perl5Packages.ArchiveLibarchive

perl5Packages.ArchiveLibarchiveExtract

perl5Packages.ArchiveLibarchivePeek

perl5Packages.ArchiveTar

perl5Packages.ArchiveTarWrapper

perl5Packages.ArchiveZip

perl5Packages.ArchiveZip_1_53

perl5Packages.ArrayCompare

perl5Packages.ArrayDiff

perl5Packages.ArrayFIFO

perl5Packages.ArrayRefElem

perl5Packages.ArrayUtils

perl5Packages.AstroFITSHeader

perl5Packages.AsyncPing

perl5Packages.AsyncUtil

perl5Packages.AttributeParamsValidate

perl5Packages.AudioCuefileParser

perl5Packages.AudioFLACHeader

perl5Packages.AudioScan

perl5Packages.AuthenDecHpwd

perl5Packages.AuthenHtpasswd

perl5Packages.AuthenKrb5

perl5Packages.AuthenKrb5Admin

perl5Packages.AuthenModAuthPubTkt

perl5Packages.AuthenOATH

perl5Packages.AuthenPassphrase

perl5Packages.AuthenRadius

perl5Packages.AuthenSASL

perl5Packages.AuthenSASLSASLprep

perl5Packages.AuthenSCRAM

perl5Packages.AuthenSimple

perl5Packages.AuthenSimplePasswd

perl5Packages.Autobox

perl5Packages.Autodia

perl5Packages.BC

perl5Packages.BCOW

perl5Packages.BDB

perl5Packages.BFlags

perl5Packages.BHooksEndOfScope

perl5Packages.BHooksOPAnnotation

perl5Packages.BHooksOPCheck

perl5Packages.BKeywords

perl5Packages.BSDResource

perl5Packages.BUtils

perl5Packages.Badger

perl5Packages.BarcodeZBar

perl5Packages.BeanstalkClient

perl5Packages.BerkeleyDB

perl5Packages.BioBigFile # Unfree

perl5Packages.BioDBHTS

perl5Packages.BioExtAlign

perl5Packages.BioPerl

perl5Packages.BitVector

perl5Packages.BoostGeometryUtils # Broken

perl5Packages.BotTraining

perl5Packages.BotTrainingMegaHAL

perl5Packages.BotTrainingStarCraft

perl5Packages.BusinessHours

perl5Packages.BusinessISBN

perl5Packages.BusinessISBNData

perl5Packages.BusinessISMN

perl5Packages.BusinessISSN

perl5Packages.BytesRandomSecure

perl5Packages.BytesRandomSecureTiny

perl5Packages.CBORXS

perl5Packages.CDB_File

perl5Packages.CDDBFile

perl5Packages.CDDB_get

perl5Packages.CGI

perl5Packages.CGICompile

perl5Packages.CGICookieXS

perl5Packages.CGIEmulatePSGI

perl5Packages.CGIExpand

perl5Packages.CGIFast

perl5Packages.CGIFormBuilder

perl5Packages.CGIMinimal

perl5Packages.CGIPSGI

perl5Packages.CGISession

perl5Packages.CGISimple

perl5Packages.CGIStruct

perl5Packages.CHI

perl5Packages.CLASS

perl5Packages.CLDRNumber

perl5Packages.CLIHelpers

perl5Packages.CPAN

perl5Packages.CPAN02PackagesSearch

perl5Packages.CPANAudit

perl5Packages.CPANChanges

perl5Packages.CPANChecksums

perl5Packages.CPANCommonIndex

perl5Packages.CPANDistnameInfo

perl5Packages.CPANMetaCheck

perl5Packages.CPANMini

perl5Packages.CPANPLUS

perl5Packages.CPANPerlReleases

perl5Packages.CPANUploader

perl5Packages.CSSDOM

perl5Packages.CSSInliner

perl5Packages.CSSMinifier

perl5Packages.CSSMinifierXS

perl5Packages.CSSSquish

perl5Packages.CacheCache

perl5Packages.CacheFastMmap

perl5Packages.CacheKyotoTycoon

perl5Packages.CacheMemcached

perl5Packages.CacheMemcachedFast

perl5Packages.CacheMemory

perl5Packages.CacheSimpleTimedExpiry

perl5Packages.Cairo

perl5Packages.CairoGObject

perl5Packages.CallContext

perl5Packages.CanaryStability

perl5Packages.CaptchaReCAPTCHA

perl5Packages.CaptureTiny

perl5Packages.CarpAlways

perl5Packages.CarpAssert

perl5Packages.CarpAssertMore

perl5Packages.CarpClan

perl5Packages.Carton

perl5Packages.CatalystActionREST

perl5Packages.CatalystActionRenderView

perl5Packages.CatalystAuthenticationCredentialHTTP

perl5Packages.CatalystAuthenticationStoreDBIxClass

perl5Packages.CatalystAuthenticationStoreHtpasswd

perl5Packages.CatalystAuthenticationStoreLDAP

perl5Packages.CatalystComponentInstancePerContext

perl5Packages.CatalystControllerHTMLFormFu

perl5Packages.CatalystControllerPOD

perl5Packages.CatalystDevel

perl5Packages.CatalystDispatchTypeRegex

perl5Packages.CatalystManual

perl5Packages.CatalystModelDBICSchema

perl5Packages.CatalystPluginAccessLog

perl5Packages.CatalystPluginAuthentication

perl5Packages.CatalystPluginAuthorizationACL

perl5Packages.CatalystPluginAuthorizationRoles

perl5Packages.CatalystPluginCache

perl5Packages.CatalystPluginCacheHTTP

perl5Packages.CatalystPluginCaptcha

perl5Packages.CatalystPluginConfigLoader

perl5Packages.CatalystPluginFormValidator

perl5Packages.CatalystPluginFormValidatorSimple

perl5Packages.CatalystPluginLogHandler

perl5Packages.CatalystPluginPrometheusTiny

perl5Packages.CatalystPluginSession

perl5Packages.CatalystPluginSessionDynamicExpiry

perl5Packages.CatalystPluginSessionStateCookie

perl5Packages.CatalystPluginSessionStoreFastMmap

perl5Packages.CatalystPluginSessionStoreFile

perl5Packages.CatalystPluginSmartURI

perl5Packages.CatalystPluginStackTrace

perl5Packages.CatalystPluginStaticSimple

perl5Packages.CatalystPluginStatusMessage

perl5Packages.CatalystPluginUnicodeEncoding

perl5Packages.CatalystRuntime

perl5Packages.CatalystTraitForRequestProxyBase

perl5Packages.CatalystViewCSV

perl5Packages.CatalystViewDownload

perl5Packages.CatalystViewJSON

perl5Packages.CatalystViewTT

perl5Packages.CatalystXComponentTraits

perl5Packages.CatalystXRoleApplicator

perl5Packages.CatalystXScriptServerStarman

perl5Packages.Catmandu

perl5Packages.Chart

perl5Packages.ChipcardPCSC

perl5Packages.CiscoIPPhone

perl5Packages.ClassAccessor

perl5Packages.ClassAccessorChained

perl5Packages.ClassAccessorFast

perl5Packages.ClassAccessorGrouped

perl5Packages.ClassAccessorLite

perl5Packages.ClassAutouse

perl5Packages.ClassBase

perl5Packages.ClassC3

perl5Packages.ClassC3AdoptNEXT

perl5Packages.ClassC3Componentised

perl5Packages.ClassClassgenclassgen

perl5Packages.ClassContainer

perl5Packages.ClassDataAccessor

perl5Packages.ClassDataInheritable

perl5Packages.ClassEHierarchy

perl5Packages.ClassErrorHandler

perl5Packages.ClassFactory

perl5Packages.ClassFactoryUtil

perl5Packages.ClassGomor

perl5Packages.ClassISA

perl5Packages.ClassInspector

perl5Packages.ClassIterator

perl5Packages.ClassLoad

perl5Packages.ClassLoadXS

perl5Packages.ClassLoader

perl5Packages.ClassMOP

perl5Packages.ClassMakeMethods

perl5Packages.ClassMember

perl5Packages.ClassMethodMaker # PR https://github.com/NixOS/nixpkgs/pull/576429

perl5Packages.ClassMethodModifiers

perl5Packages.ClassMix

perl5Packages.ClassObservable

perl5Packages.ClassRefresh

perl5Packages.ClassReturnValue

perl5Packages.ClassSingleton

perl5Packages.ClassStd

perl5Packages.ClassStdFast

perl5Packages.ClassThrowable

perl5Packages.ClassTiny

perl5Packages.ClassUnload

perl5Packages.ClassVirtual

perl5Packages.ClassXSAccessor

perl5Packages.Clipboard

perl5Packages.Clone

perl5Packages.CloneChoose

perl5Packages.ClonePP

perl5Packages.CodeTidyAll

perl5Packages.CodeTidyAllPluginPerlAlignMooseAttributes

perl5Packages.ColorLibrary

perl5Packages.CommandRunner

perl5Packages.CommonSense

perl5Packages.CompilerLexer

perl5Packages.CompressBzip2

perl5Packages.CompressLZF

perl5Packages.CompressRawBzip2

perl5Packages.CompressRawLzma

perl5Packages.CompressRawZlib

perl5Packages.CompressUnLZMA

perl5Packages.CompressZlib

perl5Packages.ConfigAny

perl5Packages.ConfigAutoConf

perl5Packages.ConfigGeneral

perl5Packages.ConfigGitLike

perl5Packages.ConfigGrammar

perl5Packages.ConfigINI

perl5Packages.ConfigIdentity

perl5Packages.ConfigIniFiles

perl5Packages.ConfigMVP

perl5Packages.ConfigMVPReaderINI

perl5Packages.ConfigMerge

perl5Packages.ConfigOnion

perl5Packages.ConfigProperties

perl5Packages.ConfigSimple

perl5Packages.ConfigStd

perl5Packages.ConfigTiny

perl5Packages.ConfigVersioned

perl5Packages.Connector

perl5Packages.ConstFast

perl5Packages.ContextPreserve

perl5Packages.ConvertASCIIArmour

perl5Packages.ConvertASN1

perl5Packages.ConvertBase32

perl5Packages.ConvertBencode

perl5Packages.ConvertColor

perl5Packages.ConvertPEM

perl5Packages.ConvertUU

perl5Packages.CookieBaker

perl5Packages.CookieXS

perl5Packages.Coro

perl5Packages.CoroEV

perl5Packages.Corona

perl5Packages.CpanelJSONXS

perl5Packages.CryptArgon2

perl5Packages.CryptBcrypt

perl5Packages.CryptBlowfish

perl5Packages.CryptCAST5_PP

perl5Packages.CryptCBC

perl5Packages.CryptCurve25519

perl5Packages.CryptDES

perl5Packages.CryptDESEDE3

perl5Packages.CryptDES_EDE3

perl5Packages.CryptDH

perl5Packages.CryptDHGMP

perl5Packages.CryptDSA

perl5Packages.CryptECB

perl5Packages.CryptEd25519

perl5Packages.CryptEksblowfish

perl5Packages.CryptFormat

perl5Packages.CryptHSXKPasswd

perl5Packages.CryptIDEA

perl5Packages.CryptJWT

perl5Packages.CryptMySQL

perl5Packages.CryptOpenPGP

perl5Packages.CryptOpenSSLAES

perl5Packages.CryptOpenSSLBignum

perl5Packages.CryptOpenSSLGuess

perl5Packages.CryptOpenSSLRSA

perl5Packages.CryptOpenSSLRandom

perl5Packages.CryptOpenSSLX509

perl5Packages.CryptPBKDF2

perl5Packages.CryptPKCS10

perl5Packages.CryptPassphrase

perl5Packages.CryptPassphraseArgon2

perl5Packages.CryptPassphraseBcrypt

perl5Packages.CryptPasswdMD5

perl5Packages.CryptPerl

perl5Packages.CryptRC4

perl5Packages.CryptRIPEMD160

perl5Packages.CryptRandPasswd

perl5Packages.CryptRandom

perl5Packages.CryptRandomSeed

perl5Packages.CryptRandomSource

perl5Packages.CryptRandomTESHA2

perl5Packages.CryptRijndael

perl5Packages.CryptSSLeay

perl5Packages.CryptScryptKDF

perl5Packages.CryptSmbHash

perl5Packages.CryptSodium

perl5Packages.CryptSysRandom

perl5Packages.CryptTwofish

perl5Packages.CryptURandom

perl5Packages.CryptURandomMonkeyPatch

perl5Packages.CryptUnixCryptXS

perl5Packages.CryptX

perl5Packages.CryptX509

perl5Packages.Curses

perl5Packages.CursesUI

perl5Packages.CursesUIGrid

perl5Packages.CwdGuard

perl5Packages.DBDCSV

perl5Packages.DBDMariaDB

perl5Packages.DBDMock

perl5Packages.DBDOracle # Unfree

perl5Packages.DBDPg

perl5Packages.DBDSQLite

perl5Packages.DBDmysql

perl5Packages.DBDsybase

perl5Packages.DBFile

perl5Packages.DBI

perl5Packages.DBICxTestDatabase

perl5Packages.DBIxClass

perl5Packages.DBIxClassCandy

perl5Packages.DBIxClassCursorCached

perl5Packages.DBIxClassDynamicDefault

perl5Packages.DBIxClassHTMLWidget

perl5Packages.DBIxClassHelpers

perl5Packages.DBIxClassInflateColumnSerializer

perl5Packages.DBIxClassIntrospectableM2M

perl5Packages.DBIxClassSchemaLoader

perl5Packages.DBIxConnector

perl5Packages.DBIxDBSchema

perl5Packages.DBIxIntrospector

perl5Packages.DBIxSearchBuilder

perl5Packages.DBIxSimple

perl5Packages.DBMDeep

perl5Packages.DataBinary

perl5Packages.DataBuffer

perl5Packages.DataClone

perl5Packages.DataCompactReadonly

perl5Packages.DataCompare

perl5Packages.DataDump

perl5Packages.DataDumperAutoEncode

perl5Packages.DataDumperConcise

perl5Packages.DataEntropy

perl5Packages.DataFloat

perl5Packages.DataFormValidator

perl5Packages.DataGUID

perl5Packages.DataHexDump

perl5Packages.DataHexdumper

perl5Packages.DataHierarchy

perl5Packages.DataICal

perl5Packages.DataIEEE754

perl5Packages.DataInteger

perl5Packages.DataMessagePack

perl5Packages.DataOptList

perl5Packages.DataPage

perl5Packages.DataPagePageset

perl5Packages.DataPassword

perl5Packages.DataPerl

perl5Packages.DataPrinter

perl5Packages.DataRandom

perl5Packages.DataSExpression

perl5Packages.DataSection

perl5Packages.DataSectionSimple

perl5Packages.DataSerializer

perl5Packages.DataSpreadPagination

perl5Packages.DataStag

perl5Packages.DataStreamBulk

perl5Packages.DataStructureUtil

perl5Packages.DataTaxi

perl5Packages.DataULID

perl5Packages.DataURIEncode

perl5Packages.DataUUID

perl5Packages.DataUUIDMT

perl5Packages.DataUniqid

perl5Packages.DataUtil

perl5Packages.DataValidateDomain

perl5Packages.DataValidateIP

perl5Packages.DataValidateURI

perl5Packages.DataVisitor

perl5Packages.DateCalc

perl5Packages.DateExtract

perl5Packages.DateManip

perl5Packages.DateRange

perl5Packages.DateSimple

perl5Packages.DateTime

perl5Packages.DateTimeCalendarJulian

perl5Packages.DateTimeEventICal

perl5Packages.DateTimeEventRecurrence

perl5Packages.DateTimeFormatBuilder

perl5Packages.DateTimeFormatDateParse

perl5Packages.DateTimeFormatFlexible

perl5Packages.DateTimeFormatHTTP

perl5Packages.DateTimeFormatICal

perl5Packages.DateTimeFormatISO8601

perl5Packages.DateTimeFormatMail

perl5Packages.DateTimeFormatMySQL

perl5Packages.DateTimeFormatNatural

perl5Packages.DateTimeFormatPg

perl5Packages.DateTimeFormatRFC3339

perl5Packages.DateTimeFormatSQLite

perl5Packages.DateTimeFormatStrptime

perl5Packages.DateTimeFormatW3CDTF

perl5Packages.DateTimeHiRes

perl5Packages.DateTimeLocale

perl5Packages.DateTimeSet

perl5Packages.DateTimeTimeZone

perl5Packages.DateTimeXEasy

perl5Packages.DebugShowStuff

perl5Packages.Deliantra

perl5Packages.DevelCaller

perl5Packages.DevelCamelcadedb

perl5Packages.DevelCheckBin

perl5Packages.DevelCheckCompiler

perl5Packages.DevelCheckOS

perl5Packages.DevelChecklib

perl5Packages.DevelCover

perl5Packages.DevelCycle

perl5Packages.DevelDeclare

perl5Packages.DevelDeprecate

perl5Packages.DevelDeprecationsEnvironmental

perl5Packages.DevelFindPerl

perl5Packages.DevelGlobalDestruction

perl5Packages.DevelGlobalPhase

perl5Packages.DevelHide

perl5Packages.DevelLeak

perl5Packages.DevelNYTProf

perl5Packages.DevelOverloadInfo

perl5Packages.DevelOverrideGlobalRequire

perl5Packages.DevelPPPort

perl5Packages.DevelPartialDump

perl5Packages.DevelPatchPerl

perl5Packages.DevelRefcount

perl5Packages.DevelSize

perl5Packages.DevelStackTrace

perl5Packages.DevelStackTraceAsHTML

perl5Packages.DevelSymdump

perl5Packages.DevelTrace

perl5Packages.DeviceMAC

perl5Packages.DeviceOUI

perl5Packages.DeviceSerialPort

perl5Packages.DigestCRC

perl5Packages.DigestHMAC

perl5Packages.DigestHMAC_SHA1

perl5Packages.DigestJHash

perl5Packages.DigestMD2

perl5Packages.DigestMD4

perl5Packages.DigestMD5File

perl5Packages.DigestPerlMD5

perl5Packages.DigestSHA1

perl5Packages.DigestSHA3

perl5Packages.DigestSRI

perl5Packages.DirManifest

perl5Packages.DirSelf

perl5Packages.DispatchClass

perl5Packages.DistBuild

perl5Packages.DistCheckConflicts

perl5Packages.DistZilla

perl5Packages.DistZillaPluginBundleTestingMania

perl5Packages.DistZillaPluginCheckChangeLog

perl5Packages.DistZillaPluginMojibakeTests

perl5Packages.DistZillaPluginNoTabsTests

perl5Packages.DistZillaPluginPodWeaver

perl5Packages.DistZillaPluginReadmeAnyFromPod

perl5Packages.DistZillaPluginReadmeMarkdownFromPod

perl5Packages.DistZillaPluginTestCPANChanges

perl5Packages.DistZillaPluginTestCPANMetaJSON

perl5Packages.DistZillaPluginTestCompile

perl5Packages.DistZillaPluginTestDistManifest

perl5Packages.DistZillaPluginTestEOL

perl5Packages.DistZillaPluginTestKwalitee

perl5Packages.DistZillaPluginTestMinimumVersion

perl5Packages.DistZillaPluginTestNoTabs

perl5Packages.DistZillaPluginTestPerlCritic

perl5Packages.DistZillaPluginTestPodLinkCheck

perl5Packages.DistZillaPluginTestPortability

perl5Packages.DistZillaPluginTestSynopsis

perl5Packages.DistZillaPluginTestUnusedVars

perl5Packages.DistZillaPluginTestVersion

perl5Packages.DistZillaRoleFileWatcher

perl5Packages.DistributionMetadata

perl5Packages.Dotenv

perl5Packages.Dumbbench

perl5Packages.ENVUtil

perl5Packages.EV

perl5Packages.EmailAbstract

perl5Packages.EmailAddress

perl5Packages.EmailAddressList

perl5Packages.EmailAddressXS

perl5Packages.EmailDateFormat

perl5Packages.EmailMIME

perl5Packages.EmailMIMEAttachmentStripper

perl5Packages.EmailMIMEContentType

perl5Packages.EmailMIMEEncodings

perl5Packages.EmailMIMEModifier

perl5Packages.EmailMessageID

perl5Packages.EmailOutlookMessage

perl5Packages.EmailReply

perl5Packages.EmailSend

perl5Packages.EmailSender

perl5Packages.EmailSimple

perl5Packages.EmailStuffer

perl5Packages.EmailValid

perl5Packages.EmailValidLoose

perl5Packages.Encode

perl5Packages.EncodeBase32GMP

perl5Packages.EncodeDetect

perl5Packages.EncodeEUCJPASCII

perl5Packages.EncodeHanExtra # CA: self-referential paths

perl5Packages.EncodeIMAPUTF7

perl5Packages.EncodeJIS2K

perl5Packages.EncodeLocale

perl5Packages.EncodeNewlines

perl5Packages.EncodePunycode

perl5Packages.Env

perl5Packages.EnvPath

perl5Packages.EnvSanctify

perl5Packages.Error

perl5Packages.EvalClosure

perl5Packages.EvalSafe

perl5Packages.ExcelWriterXLSX

perl5Packages.ExceptionBase

perl5Packages.ExceptionClass

perl5Packages.ExceptionDied

perl5Packages.ExceptionWarning

perl5Packages.Expect

perl5Packages.ExpectSimple

perl5Packages.ExporterDeclare

perl5Packages.ExporterLite

perl5Packages.ExporterTiny

perl5Packages.ExtUtilsBuilder

perl5Packages.ExtUtilsBuilderCompiler

perl5Packages.ExtUtilsCChecker

perl5Packages.ExtUtilsCommand

perl5Packages.ExtUtilsConfig

perl5Packages.ExtUtilsConstant

perl5Packages.ExtUtilsCppGuess

perl5Packages.ExtUtilsDepends

perl5Packages.ExtUtilsF77

perl5Packages.ExtUtilsH2PM

perl5Packages.ExtUtilsHelpers

perl5Packages.ExtUtilsInstall

perl5Packages.ExtUtilsInstallPaths

perl5Packages.ExtUtilsLibBuilder

perl5Packages.ExtUtilsMakeMaker

perl5Packages.ExtUtilsMakeMakerCPANfile

perl5Packages.ExtUtilsPkgConfig

perl5Packages.ExtUtilsTypemap

perl5Packages.ExtUtilsTypemapsDefault

perl5Packages.ExtUtilsXSBuilder

perl5Packages.ExtUtilsXSpp

perl5Packages.FCGI

perl5Packages.FCGIClient

perl5Packages.FCGIProcManager

perl5Packages.FFIC

perl5Packages.FFICStat

perl5Packages.FFICheckLib

perl5Packages.FFIPlatypus

perl5Packages.FFIPlatypusTypeEnum

perl5Packages.FFIPlatypusTypePtrObject

perl5Packages.FatalException

perl5Packages.FeatureCompatTry

perl5Packages.FennecLite

perl5Packages.FileBOM

perl5Packages.FileBaseDir

perl5Packages.FileChangeNotify

perl5Packages.FileCheckTree

perl5Packages.FileCopyRecursive

perl5Packages.FileCopyRecursiveReduced

perl5Packages.FileCountLines

perl5Packages.FileDesktopEntry

perl5Packages.FileDirList

perl5Packages.FileFcntlLock

perl5Packages.FileFindIterator

perl5Packages.FileFindObject

perl5Packages.FileFindObjectRule

perl5Packages.FileFindRule

perl5Packages.FileFindRulePerl

perl5Packages.FileFinder

perl5Packages.FileFnMatch

perl5Packages.FileGrep

perl5Packages.FileHandleUnget

perl5Packages.FileHomeDir

perl5Packages.FileKDBX

perl5Packages.FileKeePass

perl5Packages.FileLibMagic

perl5Packages.FileListing

perl5Packages.FileLoadLines

perl5Packages.FileMMagic

perl5Packages.FileMap

perl5Packages.FileMimeInfo

perl5Packages.FileModified

perl5Packages.FileNFSLock

perl5Packages.FileNext

perl5Packages.FilePath

perl5Packages.FilePid

perl5Packages.FileReadBackwards

perl5Packages.FileRemove

perl5Packages.FileShare

perl5Packages.FileShareDir

perl5Packages.FileShareDirDist

perl5Packages.FileShareDirInstall

perl5Packages.FileShouldUpdate

perl5Packages.FileSlurp

perl5Packages.FileSlurpTiny

perl5Packages.FileSlurper

perl5Packages.FileTail

perl5Packages.FileTouch

perl5Packages.FileTreeCreate

perl5Packages.FileType

perl5Packages.FileUtil

perl5Packages.FileUtilTempdir

perl5Packages.FileWhich

perl5Packages.FileXDG

perl5Packages.FileZglob

perl5Packages.Filechdir

perl5Packages.Filechmod

perl5Packages.FilechmodRecursive

perl5Packages.Filelchown

perl5Packages.Filepushd

perl5Packages.FilesysDf

perl5Packages.FilesysDiskUsage

perl5Packages.FilesysNotifySimple

perl5Packages.Filter

perl5Packages.FinanceQuote

perl5Packages.FindLib

perl5Packages.FontAFM

perl5Packages.FontTTF

perl5Packages.ForksSuper # CA: not reproducible https://github.com/NixOS/nixpkgs/issues/577957

perl5Packages.FormValidatorSimple

perl5Packages.FreezeThaw

perl5Packages.FunctionParameters

perl5Packages.Furl

perl5Packages.Future

perl5Packages.FutureAsyncAwait

perl5Packages.FutureIO

perl5Packages.FutureQueue

perl5Packages.GD

perl5Packages.GDGraph

perl5Packages.GDSecurityImage

perl5Packages.GDText

perl5Packages.GSSAPI

perl5Packages.GamesSolitaireVerify

perl5Packages.GeoIP

perl5Packages.GeoIP2

perl5Packages.GeographyCountries

perl5Packages.GetoptArgvFile

perl5Packages.GetoptLong

perl5Packages.GetoptLongDescriptive

perl5Packages.GetoptTabular

perl5Packages.Git

perl5Packages.GitAutofixup

perl5Packages.GitPurePerl

perl5Packages.GitRepository

perl5Packages.GitVersionCompare

perl5Packages.Glib

perl5Packages.GlibObjectIntrospection

perl5Packages.GnuPGInterface

perl5Packages.GoferTransporthttp

perl5Packages.GooCanvas2

perl5Packages.GooCanvas2CairoTypes

perl5Packages.GoogleProtocolBuffers

perl5Packages.Graph

perl5Packages.GraphViz

perl5Packages.GraphViz2

perl5Packages.GraphicsColor

perl5Packages.GraphicsTIFF

perl5Packages.GraphicsToolkitColor

perl5Packages.GrowlGNTP

perl5Packages.Gtk3

perl5Packages.Gtk3ImageView

perl5Packages.Gtk3SimpleList

perl5Packages.Guard

perl5Packages.HTMLClean

perl5Packages.HTMLElementExtended

perl5Packages.HTMLEscape

perl5Packages.HTMLForm

perl5Packages.HTMLFormFu

perl5Packages.HTMLFormFuMultiForm

perl5Packages.HTMLFormHandler

perl5Packages.HTMLFormatExternal

perl5Packages.HTMLFormatTextWithLinks

perl5Packages.HTMLFormatTextWithLinksAndTables

perl5Packages.HTMLFormatter

perl5Packages.HTMLFromANSI

perl5Packages.HTMLGumbo

perl5Packages.HTMLMason

perl5Packages.HTMLMasonPSGIHandler

perl5Packages.HTMLParser

perl5Packages.HTMLQuery

perl5Packages.HTMLQuoted

perl5Packages.HTMLRewriteAttributes

perl5Packages.HTMLScrubber

perl5Packages.HTMLSelectorXPath

perl5Packages.HTMLStripScripts

perl5Packages.HTMLStripScriptsParser

perl5Packages.HTMLTableExtract

perl5Packages.HTMLTagCloud

perl5Packages.HTMLTagset

perl5Packages.HTMLTemplate

perl5Packages.HTMLTidy

perl5Packages.HTMLTiny

perl5Packages.HTMLTokeParserSimple

perl5Packages.HTMLTree

perl5Packages.HTMLTreeBuilderXPath

perl5Packages.HTMLWidget

perl5Packages.HTTPAcceptLanguage

perl5Packages.HTTPBody

perl5Packages.HTTPCookieJar

perl5Packages.HTTPCookies

perl5Packages.HTTPDAV

perl5Packages.HTTPDaemon

perl5Packages.HTTPDaemonSSL

perl5Packages.HTTPDate

perl5Packages.HTTPEntityParser

perl5Packages.HTTPHeadersActionPack

perl5Packages.HTTPHeadersFast

perl5Packages.HTTPLite

perl5Packages.HTTPMessage

perl5Packages.HTTPMultiPartParser

perl5Packages.HTTPNegotiate

perl5Packages.HTTPParserXS

perl5Packages.HTTPProxy

perl5Packages.HTTPRequestAsCGI

perl5Packages.HTTPResponseEncoding

perl5Packages.HTTPServerSimple

perl5Packages.HTTPServerSimpleAuthen

perl5Packages.HTTPServerSimpleMason

perl5Packages.HTTPServerSimplePSGI

perl5Packages.HTTPTinyCache

perl5Packages.HTTPTinyish

perl5Packages.Hailo

perl5Packages.HamAPRSFAP

perl5Packages.HashDiff

perl5Packages.HashFlatten

perl5Packages.HashMerge

perl5Packages.HashMergeExtra

perl5Packages.HashMergeSimple

perl5Packages.HashMoreUtils

perl5Packages.HashMultiValue

perl5Packages.HashOrdered

perl5Packages.HashSafeKeys

perl5Packages.HashSharedMem

perl5Packages.HashStoredIterator

perl5Packages.HashUtilFieldHashCompat

perl5Packages.HeapFibonacci

perl5Packages.HookLexWrap

perl5Packages.IMAPClient

perl5Packages.IO

perl5Packages.IOAIO

perl5Packages.IOAll

perl5Packages.IOAsync

perl5Packages.IOAsyncSSL

perl5Packages.IOCapture

perl5Packages.IOCaptureOutput

perl5Packages.IOCompress

perl5Packages.IOCompressBrotli

perl5Packages.IODigest

perl5Packages.IOHTML

perl5Packages.IOHandleUtil

perl5Packages.IOInteractive

perl5Packages.IOInteractiveTiny

perl5Packages.IOInterface

perl5Packages.IOLockedFile

perl5Packages.IOMultiplex

perl5Packages.IOPager

perl5Packages.IOPipely

perl5Packages.IOPrompt

perl5Packages.IOPty

perl5Packages.IOSessionData

perl5Packages.IOSocketINET6

perl5Packages.IOSocketInet6

perl5Packages.IOSocketSSL

perl5Packages.IOSocketSocks

perl5Packages.IOSocketTimeout

perl5Packages.IOString

perl5Packages.IOStringy

perl5Packages.IOStty

perl5Packages.IOTee

perl5Packages.IOTieCombine

perl5Packages.IOTty

perl5Packages.IOstringy

perl5Packages.IPCConcurrencyLimit

perl5Packages.IPCRun

perl5Packages.IPCRun3

perl5Packages.IPCShareLite

perl5Packages.IPCShareable

perl5Packages.IPCSignal

perl5Packages.IPCSysV

perl5Packages.IPCSystemSimple

perl5Packages.IPCountry

perl5Packages.IRCUtils

perl5Packages.ImageExifTool

perl5Packages.ImageInfo

perl5Packages.ImageMagick

perl5Packages.ImageOCRTesseract

perl5Packages.ImagePNGLibpng

perl5Packages.ImageSane

perl5Packages.ImageScale

perl5Packages.ImageSize

perl5Packages.Imager

perl5Packages.ImagerQRCode

perl5Packages.ImportInto

perl5Packages.Importer

perl5Packages.Inline

perl5Packages.InlineC

perl5Packages.InlineJava # CA: not reproducible https://github.com/NixOS/nixpkgs/issues/577871

perl5Packages.IteratorSimple

perl5Packages.JSON

perl5Packages.JSONAny

perl5Packages.JSONCreate

perl5Packages.JSONMaybeXS

perl5Packages.JSONPP

perl5Packages.JSONPPCompat5006

perl5Packages.JSONParse

perl5Packages.JSONValidator

perl5Packages.JSONWebToken

perl5Packages.JSONXS

perl5Packages.JSONXSVersionOneAndTwo

perl5Packages.JavaScriptMinifierXS

perl5Packages.JavaScriptValueEscape

perl5Packages.LEOCHARRECLI

perl5Packages.LEOCHARREDebug

perl5Packages.LWP

perl5Packages.LWPAuthenOAuth

perl5Packages.LWPMediaTypes

perl5Packages.LWPProtocolConnect

perl5Packages.LWPProtocolHttps

perl5Packages.LWPProtocolconnect

perl5Packages.LWPProtocolhttp10

perl5Packages.LWPProtocolhttps

perl5Packages.LWPUserAgent

perl5Packages.LWPUserAgentCached

perl5Packages.LWPUserAgentDNSHosts

perl5Packages.LWPUserAgentDetermined

perl5Packages.LWPUserAgentMockable

perl5Packages.LWPxParanoidAgent

perl5Packages.LaTeXML

perl5Packages.Later

perl5Packages.LatexIndent

perl5Packages.LexicalSealRequireHints

perl5Packages.LinguaENFindNumber

perl5Packages.LinguaENInflect

perl5Packages.LinguaENInflectNumber

perl5Packages.LinguaENInflectPhrase

perl5Packages.LinguaENNumberIsOrdinal

perl5Packages.LinguaENTagger

perl5Packages.LinguaENWords2Nums

perl5Packages.LinguaPTStemmer

perl5Packages.LinguaStem

perl5Packages.LinguaStemFr

perl5Packages.LinguaStemIt

perl5Packages.LinguaStemRu

perl5Packages.LinguaStemSnowballDa

perl5Packages.LinguaTranslit

perl5Packages.LinkEmbedder

perl5Packages.LinuxACL

perl5Packages.LinuxDesktopFiles

perl5Packages.LinuxDistribution

perl5Packages.LinuxFD

perl5Packages.LinuxInotify2

perl5Packages.Linuxusermod

perl5Packages.ListAllUtils

perl5Packages.ListBinarySearch

perl5Packages.ListCompare

perl5Packages.ListMoreUtils

perl5Packages.ListMoreUtilsXS

perl5Packages.ListSomeUtils

perl5Packages.ListUtilsBy

perl5Packages.LocaleCodes

perl5Packages.LocaleGettext

perl5Packages.LocaleMOFile

perl5Packages.LocaleMaketextFuzzy

perl5Packages.LocaleMaketextLexicon

perl5Packages.LocaleMaketextLexiconGetcontext

perl5Packages.LocaleMsgfmt

perl5Packages.LocalePO

perl5Packages.LocaleTextDomainOO

perl5Packages.LocaleTextDomainOOUtil

perl5Packages.LocaleUtilsPlaceholderBabelFish

perl5Packages.LocaleUtilsPlaceholderMaketext

perl5Packages.LocaleUtilsPlaceholderNamed

perl5Packages.LockFileSimple

perl5Packages.Log4Perl

perl5Packages.LogAny

perl5Packages.LogAnyAdapterLog4perl

perl5Packages.LogAnyAdapterTAP

perl5Packages.LogContextual

perl5Packages.LogDispatch

perl5Packages.LogDispatchArray

perl5Packages.LogDispatchFileRotate

perl5Packages.LogDispatchouli

perl5Packages.LogHandler

perl5Packages.LogJournald

perl5Packages.LogLog4perl

perl5Packages.LogLogLite

perl5Packages.LogMessage

perl5Packages.LogMessageSimple

perl5Packages.LogTrace

perl5Packages.LogfileRotate

perl5Packages.Logger

perl5Packages.LongJump

perl5Packages.MCE

perl5Packages.MCEShared

perl5Packages.MHonArc

perl5Packages.MIMEBase32

perl5Packages.MIMECharset

perl5Packages.MIMEEncWords

perl5Packages.MIMELite

perl5Packages.MIMELiteHTML

perl5Packages.MIMETools

perl5Packages.MIMETypes

perl5Packages.MIMEtools

perl5Packages.MLDBM

perl5Packages.MNI-Perllib

perl5Packages.MP3CutGapless

perl5Packages.MP3Info

perl5Packages.MP3Tag

perl5Packages.MROCompat

perl5Packages.MacPasteboard # Unsupported system

perl5Packages.MacPropertyList

perl5Packages.MacSysProfile # Unsupported system

perl5Packages.MailAuthenticationResults

perl5Packages.MailBox

perl5Packages.MailDKIM

perl5Packages.MailDMARC

perl5Packages.MailIMAPClient

perl5Packages.MailMaildir

perl5Packages.MailMboxMessageParser

perl5Packages.MailMessage

perl5Packages.MailPOP3Client

perl5Packages.MailRFC822Address

perl5Packages.MailSPF

perl5Packages.MailSender

perl5Packages.MailSendmail

perl5Packages.MailTools

perl5Packages.MailTransport

perl5Packages.MathBase85

perl5Packages.MathBaseConvert # PR https://github.com/NixOS/nixpkgs/pull/577862 merged

perl5Packages.MathBigInt

perl5Packages.MathBigIntGMP

perl5Packages.MathBigIntLite

perl5Packages.MathCalcParser # Marked as broken

perl5Packages.MathCalcUnits

perl5Packages.MathClipper

perl5Packages.MathConvexHullMonotoneChain

perl5Packages.MathFibonacci

perl5Packages.MathGMP

perl5Packages.MathGMPz

perl5Packages.MathGeometryVoronoi

perl5Packages.MathInt128

perl5Packages.MathInt64

perl5Packages.MathLibm

perl5Packages.MathPari # CA: not reproducible https://github.com/NixOS/nixpkgs/issues/577880/

perl5Packages.MathPlanePath

perl5Packages.MathPrimeUtil

perl5Packages.MathPrimeUtilGMP

perl5Packages.MathProvablePrime

perl5Packages.MathRandom

perl5Packages.MathRandomISAAC

perl5Packages.MathRandomMTAuto

perl5Packages.MathRandomSecure

perl5Packages.MathRound

perl5Packages.MathVecStat

perl5Packages.MaxMindDBCommon

perl5Packages.MaxMindDBReader

perl5Packages.MaxMindDBReaderXS

perl5Packages.MaxMindDBWriter

perl5Packages.Memoize

perl5Packages.MemoizeExpireLRU

perl5Packages.MemoryProcess

perl5Packages.MemoryUsage

perl5Packages.Menlo

perl5Packages.MenloLegacy

perl5Packages.MetaBuilder

perl5Packages.MetaCPANClient

perl5Packages.MethodSignaturesSimple

perl5Packages.MetricsAny

perl5Packages.Minion

perl5Packages.MinionBackendRedis

perl5Packages.MinionBackendSQLite

perl5Packages.MinionBackendmysql

perl5Packages.MixinLinewise

perl5Packages.Mo

perl5Packages.MockConfig

perl5Packages.MockMonkeyPatch

perl5Packages.ModernPerl

perl5Packages.ModuleBuild

perl5Packages.ModuleBuildDeprecated

perl5Packages.ModuleBuildPluggable

perl5Packages.ModuleBuildPluggableCPANfile

perl5Packages.ModuleBuildPluggablePPPort

perl5Packages.ModuleBuildTiny

perl5Packages.ModuleBuildWithXSpp

perl5Packages.ModuleBuildXSUtil

perl5Packages.ModuleCPANTSAnalyse

perl5Packages.ModuleCPANfile

perl5Packages.ModuleCompile

perl5Packages.ModuleExtractUse

perl5Packages.ModuleExtractVERSION

perl5Packages.ModuleFind

perl5Packages.ModuleImplementation

perl5Packages.ModuleInfo

perl5Packages.ModuleInstall

perl5Packages.ModuleInstallAuthorRequires

perl5Packages.ModuleInstallAuthorTests

perl5Packages.ModuleInstallGithubMeta

perl5Packages.ModuleInstallReadmeFromPod

perl5Packages.ModuleInstallReadmeMarkdownFromPod

perl5Packages.ModuleInstallRepository

perl5Packages.ModuleInstallXSUtil

perl5Packages.ModuleManifest

perl5Packages.ModulePath

perl5Packages.ModulePluggable

perl5Packages.ModulePluggableFast

perl5Packages.ModuleRefresh

perl5Packages.ModuleRuntime

perl5Packages.ModuleRuntimeConflicts

perl5Packages.ModuleScanDeps

perl5Packages.ModuleSignature

perl5Packages.ModuleUtil

perl5Packages.ModuleVersions

perl5Packages.ModuleVersionsReport

perl5Packages.Modulecpmfile

perl5Packages.MojoDOM58

perl5Packages.MojoIOLoopDelay

perl5Packages.MojoIOLoopForkCall

perl5Packages.MojoJWT

perl5Packages.MojoPg

perl5Packages.MojoRedis

perl5Packages.MojoSAML

perl5Packages.MojoSQLite

perl5Packages.MojoUserAgentCached

perl5Packages.Mojolicious

perl5Packages.MojoliciousPluginAssetPack

perl5Packages.MojoliciousPluginGravatar

perl5Packages.MojoliciousPluginI18N

perl5Packages.MojoliciousPluginMail

perl5Packages.MojoliciousPluginOpenAPI

perl5Packages.MojoliciousPluginRenderFile

perl5Packages.MojoliciousPluginStatus

perl5Packages.MojoliciousPluginSyslog

perl5Packages.MojoliciousPluginTemplateToolkit

perl5Packages.MojoliciousPluginTextExceptions

perl5Packages.MojoliciousPluginWebpack

perl5Packages.Mojomysql

perl5Packages.MonitoringPlugin

perl5Packages.Moo

perl5Packages.MooX

perl5Packages.MooXAliases

perl5Packages.MooXCmd

perl5Packages.MooXHandlesVia

perl5Packages.MooXLocalePassthrough

perl5Packages.MooXLocaleTextDomainOO

perl5Packages.MooXOptions

perl5Packages.MooXSingleton

perl5Packages.MooXStrictConstructor

perl5Packages.MooXTypeTiny

perl5Packages.MooXTypesMooseLike

perl5Packages.MooXTypesMooseLikeNumeric

perl5Packages.MooXlate

perl5Packages.Moose

perl5Packages.MooseAutobox

perl5Packages.MooseXABC

perl5Packages.MooseXAliases

perl5Packages.MooseXAppCmd

perl5Packages.MooseXAttributeChained

perl5Packages.MooseXAttributeHelpers

perl5Packages.MooseXClone

perl5Packages.MooseXConfigFromFile

perl5Packages.MooseXDaemonize

perl5Packages.MooseXEmulateClassAccessorFast

perl5Packages.MooseXGetopt

perl5Packages.MooseXHasOptions

perl5Packages.MooseXHasSugar

perl5Packages.MooseXLazyRequire

perl5Packages.MooseXMarkAsMethods

perl5Packages.MooseXMethodAttributes

perl5Packages.MooseXNonMoose

perl5Packages.MooseXOneArgNew

perl5Packages.MooseXParamsValidate

perl5Packages.MooseXRelatedClassRoles

perl5Packages.MooseXRoleParameterized

perl5Packages.MooseXRoleWithOverloading

perl5Packages.MooseXRunnable

perl5Packages.MooseXSemiAffordanceAccessor

perl5Packages.MooseXSetOnce

perl5Packages.MooseXSingleton

perl5Packages.MooseXStorage

perl5Packages.MooseXStorageFormatJSONpm

perl5Packages.MooseXStrictConstructor

perl5Packages.MooseXTraits

perl5Packages.MooseXTraitsPluggable

perl5Packages.MooseXTypes

perl5Packages.MooseXTypesCommon

perl5Packages.MooseXTypesDateTime

perl5Packages.MooseXTypesDateTimeMoreCoercions

perl5Packages.MooseXTypesLoadableClass

perl5Packages.MooseXTypesPathClass

perl5Packages.MooseXTypesPathTiny

perl5Packages.MooseXTypesPerl

perl5Packages.MooseXTypesStringlike

perl5Packages.MooseXTypesStructured

perl5Packages.MooseXTypesURI

perl5Packages.Mouse

perl5Packages.MouseXConfigFromFile

perl5Packages.MouseXGetOpt

perl5Packages.MouseXGetopt

perl5Packages.MouseXNativeTraits

perl5Packages.MouseXSimpleConfig

perl5Packages.MouseXTypes

perl5Packages.MouseXTypesPathClass

perl5Packages.MozillaCA

perl5Packages.MozillaLdap

perl5Packages.MsgPackRaw

perl5Packages.MusicBrainz

perl5Packages.MusicBrainzDiscID

perl5Packages.MustacheSimple

perl5Packages.MySQLDiff

perl5Packages.NTLM

perl5Packages.NamespaceAutoclean

perl5Packages.NamespaceClean

perl5Packages.NeovimExt

perl5Packages.NetAMQP

perl5Packages.NetAddrIP

perl5Packages.NetAmazonAWSSign

perl5Packages.NetAmazonEC2

perl5Packages.NetAmazonMechanicalTurk

perl5Packages.NetAmazonS3

perl5Packages.NetAmazonS3Policy

perl5Packages.NetAsyncHTTP

perl5Packages.NetAsyncHTTPServer

perl5Packages.NetAsyncPing

perl5Packages.NetAsyncWebSocket

perl5Packages.NetCIDR

perl5Packages.NetCIDRLite

perl5Packages.NetCUPS

perl5Packages.NetCoverArtArchive

perl5Packages.NetDBus

perl5Packages.NetDNS

perl5Packages.NetDNSNative

perl5Packages.NetDNSResolverMock

perl5Packages.NetDNSResolverProgrammable

perl5Packages.NetDomainTLD

perl5Packages.NetFastCGI

perl5Packages.NetFrame

perl5Packages.NetFrameLayerIPv6

perl5Packages.NetFreeDB

perl5Packages.NetHTTP

perl5Packages.NetHTTPSNB

perl5Packages.NetIDNEncode

perl5Packages.NetIMAPClient

perl5Packages.NetINET6Glue

perl5Packages.NetIP

perl5Packages.NetIPLite

perl5Packages.NetIPXS

perl5Packages.NetIPv4Addr

perl5Packages.NetIPv6Addr

perl5Packages.NetIdent

perl5Packages.NetLDAP

perl5Packages.NetLDAPSID

perl5Packages.NetLDAPServer

perl5Packages.NetLDAPServerTest

perl5Packages.NetLibIDN2

perl5Packages.NetMPD

perl5Packages.NetMQTTSimple

perl5Packages.NetNVD

perl5Packages.NetNetmask

perl5Packages.NetOAuth

perl5Packages.NetOpenIDCommon

perl5Packages.NetOpenIDConsumer

perl5Packages.NetOpenSSH

perl5Packages.NetPatricia

perl5Packages.NetPing

perl5Packages.NetPrometheus

perl5Packages.NetRemctl

perl5Packages.NetSCP

perl5Packages.NetSFTPForeign

perl5Packages.NetSMTP

perl5Packages.NetSMTPSSL

perl5Packages.NetSMTPTLS

perl5Packages.NetSMTPTLSButMaintained

perl5Packages.NetSNMP

perl5Packages.NetSNPP

perl5Packages.NetSSH

perl5Packages.NetSSHPerl

perl5Packages.NetSSLeay

perl5Packages.NetServer

perl5Packages.NetServerCoro

perl5Packages.NetServerSSPrefork

perl5Packages.NetStatsd

perl5Packages.NetTelnet

perl5Packages.NetTwitterLite

perl5Packages.NetWhoisIP

perl5Packages.NetWorks

perl5Packages.NetZooKeeper

perl5Packages.NumberBytesHuman

perl5Packages.NumberCompare

perl5Packages.NumberFormat

perl5Packages.NumberFraction

perl5Packages.NumberMisc

perl5Packages.NumberPhone

perl5Packages.NumberWithError

perl5Packages.OLEStorageLight

perl5Packages.OLEStorage_Lite

perl5Packages.ObjectAccessor

perl5Packages.ObjectEvent

perl5Packages.ObjectInsideOut

perl5Packages.ObjectPad

perl5Packages.ObjectSignature

perl5Packages.OggVorbisHeaderPurePerl

perl5Packages.Opcodes

perl5Packages.OpenAPIClient

perl5Packages.OpenGL

perl5Packages.OpenOfficeOODoc # PR https://github.com/NixOS/nixpkgs/pull/577885

perl5Packages.PARDist

perl5Packages.PAUSEPermissions

perl5Packages.PBKDF2Tiny

perl5Packages.PDFAPI2

perl5Packages.PDFBuilder

perl5Packages.PDL # PR https://github.com/NixOS/nixpkgs/pull/577899

perl5Packages.PHPSerialization

perl5Packages.PLS

perl5Packages.POE

perl5Packages.POETestLoops

perl5Packages.POSIXAtFork

perl5Packages.POSIXstrftimeCompiler

perl5Packages.PPI

perl5Packages.PPIxQuoteLike

perl5Packages.PPIxRegexp

perl5Packages.PPIxUtilities

perl5Packages.PPIxUtils

perl5Packages.PPR

perl5Packages.PSGI

perl5Packages.PackageConstants

perl5Packages.PackageDeprecationManager

perl5Packages.PackageStash

perl5Packages.PackageStashXS

perl5Packages.PackageVariant

perl5Packages.PadWalker

perl5Packages.Pango

perl5Packages.ParallelForkManager

perl5Packages.ParallelLoops

perl5Packages.ParallelPipes

perl5Packages.ParallelPrefork

perl5Packages.ParamsClassify

perl5Packages.ParamsUtil

perl5Packages.ParamsValidate

perl5Packages.ParamsValidationCompiler

perl5Packages.Paranoid

perl5Packages.Parent

perl5Packages.ParseDebControl

perl5Packages.ParseDistname

perl5Packages.ParseEDID

perl5Packages.ParseIRC

perl5Packages.ParseLocalDistribution

perl5Packages.ParsePMFile

perl5Packages.ParsePlainConfig

perl5Packages.ParseRecDescent

perl5Packages.ParseSyslog

perl5Packages.ParseWin32Registry

perl5Packages.ParseYapp

perl5Packages.ParserMGC

perl5Packages.PatchReader

perl5Packages.PathClass

perl5Packages.PathDispatcher

perl5Packages.PathIteratorRule

perl5Packages.PathTiny

perl5Packages.PathTools

perl5Packages.Pegex

perl5Packages.PerconaToolkit # PR https://github.com/NixOS/nixpkgs/pull/577534

perl5Packages.Perl5lib

perl5Packages.Perl6Junction

perl5Packages.PerlCritic

perl5Packages.PerlCriticCommunity

perl5Packages.PerlCriticMoose

perl5Packages.PerlCriticPolicyPliceaseProhibitArrayAssignAref

perl5Packages.PerlCriticPolicyVariablesProhibitLoopOnHash

perl5Packages.PerlCriticPulp

perl5Packages.PerlDestructLevel

perl5Packages.PerlIOLayers

perl5Packages.PerlIOeol

perl5Packages.PerlIOgzip

perl5Packages.PerlIOutf8_strict

perl5Packages.PerlIOviaTimeout

perl5Packages.PerlIOviadynamic

perl5Packages.PerlIOviasymlink

perl5Packages.PerlLanguageServer

perl5Packages.PerlMagick

perl5Packages.PerlMinimumVersion

perl5Packages.PerlPrereqScanner

perl5Packages.PerlPrereqScannerNotQuiteLite

perl5Packages.PerlStrip

perl5Packages.PerlTidy

perl5Packages.PerlVersion

perl5Packages.Perlosnames

perl5Packages.PkgConfig

perl5Packages.Plack

perl5Packages.PlackAppProxy

perl5Packages.PlackMiddlewareAuthDigest

perl5Packages.PlackMiddlewareConsoleLogger

perl5Packages.PlackMiddlewareDebug

perl5Packages.PlackMiddlewareDeflater

perl5Packages.PlackMiddlewareFixMissingBodyInRedirect

perl5Packages.PlackMiddlewareHeader

perl5Packages.PlackMiddlewareMethodOverride

perl5Packages.PlackMiddlewareRemoveRedundantBody

perl5Packages.PlackMiddlewareReverseProxy

perl5Packages.PlackMiddlewareSession

perl5Packages.PlackTestExternalServer

perl5Packages.Po4a

perl5Packages.PodAbstract

perl5Packages.PodChecker

perl5Packages.PodCoverage

perl5Packages.PodCoverageTrustPod

perl5Packages.PodElemental

perl5Packages.PodElementalPerlMunger

perl5Packages.PodEventual

perl5Packages.PodLaTeX

perl5Packages.PodMarkdown

perl5Packages.PodMarkdownGithub

perl5Packages.PodMinimumVersion

perl5Packages.PodPOM

perl5Packages.PodPOMViewTOC

perl5Packages.PodParser

perl5Packages.PodPerldoc

perl5Packages.PodPlainer

perl5Packages.PodSection

perl5Packages.PodSimple

perl5Packages.PodSpell

perl5Packages.PodStrip

perl5Packages.PodTidy

perl5Packages.PodWeaver

perl5Packages.PodWrap

perl5Packages.ProbePerl

perl5Packages.ProcBackground

perl5Packages.ProcDaemon

perl5Packages.ProcFind

perl5Packages.ProcPIDFile

perl5Packages.ProcProcessTable

perl5Packages.ProcSafeExec

perl5Packages.ProcSimple

perl5Packages.ProcWait3

perl5Packages.ProcWaitStat

perl5Packages.PrometheusTiny

perl5Packages.PrometheusTinyShared

perl5Packages.ProtocolHTTP2

perl5Packages.ProtocolRedis

perl5Packages.ProtocolRedisFaster

perl5Packages.ProtocolWebSocket

perl5Packages.RESTClient

perl5Packages.RESTUtils

perl5Packages.RPCEPCService

perl5Packages.RPM2

perl5Packages.RSSParserLite

perl5Packages.RTClientREST

perl5Packages.Razor2ClientAgent

perl5Packages.Readonly

perl5Packages.ReadonlyX

perl5Packages.ReadonlyXS

perl5Packages.Redis

perl5Packages.RefUtil

perl5Packages.RegexpAssemble

perl5Packages.RegexpCommon

perl5Packages.RegexpCommonnetCIDR

perl5Packages.RegexpCommontime

perl5Packages.RegexpGrammars

perl5Packages.RegexpIPv6

perl5Packages.RegexpParser

perl5Packages.RegexpTrie

perl5Packages.ReturnMultiLevel

perl5Packages.ReturnValue

perl5Packages.RoleBasic

perl5Packages.RoleHasMessage

perl5Packages.RoleHooks

perl5Packages.RoleIdentifiable

perl5Packages.RoleTiny

perl5Packages.RpcXML

perl5Packages.SCGI

perl5Packages.SGMLSpm

perl5Packages.SOAPLite

perl5Packages.SQLAbstract

perl5Packages.SQLAbstractClassic

perl5Packages.SQLAbstractLimit

perl5Packages.SQLAbstractPg

perl5Packages.SQLSplitStatement

perl5Packages.SQLStatement

perl5Packages.SQLTokenizer

perl5Packages.SQLTranslator

perl5Packages.SUPER

perl5Packages.SVNSimple

perl5Packages.SafeHole

perl5Packages.SafeIsa

perl5Packages.ScalarListUtils

perl5Packages.ScalarString

perl5Packages.ScalarType

perl5Packages.ScopeGuard

perl5Packages.ScopeUpper

perl5Packages.SeleniumRemoteDriver

perl5Packages.Sereal

perl5Packages.SerealDecoder

perl5Packages.SerealEncoder

perl5Packages.ServerStarter

perl5Packages.SessionToken

perl5Packages.SetInfinite

perl5Packages.SetIntSpan

perl5Packages.SetObject

perl5Packages.SetScalar

perl5Packages.ShellCommand

perl5Packages.ShellConfigGenerate

perl5Packages.ShellGuess

perl5Packages.SignalMask

perl5Packages.SmartComments

perl5Packages.SnowballNorwegian

perl5Packages.SnowballSwedish

perl5Packages.Socket6

perl5Packages.SocketNetlink

perl5Packages.SoftwareLicense

perl5Packages.SoftwareLicenseCCpack

perl5Packages.SortKey

perl5Packages.SortNaturally

perl5Packages.SortVersions

perl5Packages.Specio

perl5Packages.SpecioLibraryPathTiny

perl5Packages.Spiffy

perl5Packages.SpreadsheetCSV

perl5Packages.SpreadsheetParseExcel

perl5Packages.SpreadsheetWriteExcel

perl5Packages.SpreadsheetXLSX

perl5Packages.Starlet

perl5Packages.Starman

perl5Packages.StatisticsBasic

perl5Packages.StatisticsCaseResampling

perl5Packages.StatisticsChiSquare

perl5Packages.StatisticsDescriptive

perl5Packages.StatisticsDistributions

perl5Packages.StatisticsTTest

perl5Packages.StreamBuffered

perl5Packages.StringApprox

perl5Packages.StringBinaryInterpolation

perl5Packages.StringCRC32

perl5Packages.StringCamelCase

perl5Packages.StringCompareConstantTime

perl5Packages.StringDiff

perl5Packages.StringErrf

perl5Packages.StringEscape

perl5Packages.StringFlogger

perl5Packages.StringFormat

perl5Packages.StringFormatter

perl5Packages.StringInterpolate

perl5Packages.StringInterpolateNamed

perl5Packages.StringMkPasswd

perl5Packages.StringRandom

perl5Packages.StringRewritePrefix

perl5Packages.StringShellQuote

perl5Packages.StringSimilarity

perl5Packages.StringTT

perl5Packages.StringToIdentifierEN

perl5Packages.StringTruncate

perl5Packages.StringUtil

perl5Packages.StructDumb

perl5Packages.SubExporter

perl5Packages.SubExporterForMethods

perl5Packages.SubExporterGlobExporter

perl5Packages.SubExporterProgressive

perl5Packages.SubExporterUtil

perl5Packages.SubHandlesVia

perl5Packages.SubIdentify

perl5Packages.SubInfo

perl5Packages.SubInstall

perl5Packages.SubName

perl5Packages.SubOverride

perl5Packages.SubQuote

perl5Packages.SubStrictDecl

perl5Packages.SubUplevel

perl5Packages.Swim

perl5Packages.Switch

perl5Packages.SymbolGet

perl5Packages.SymbolGlobalName

perl5Packages.SymbolUtil

perl5Packages.SyntaxKeywordJunction

perl5Packages.SyntaxKeywordTry

perl5Packages.SysCPU

perl5Packages.SysCpuAffinity

perl5Packages.SysHostnameLong

perl5Packages.SysMemInfo

perl5Packages.SysMmap

perl5Packages.SysSigAction

perl5Packages.SysSyslog

perl5Packages.SysVirt

perl5Packages.SystemCommand

perl5Packages.TAPParserSourceHandlerpgTAP

perl5Packages.TaskCatalystTutorial

perl5Packages.TaskFreecellSolverTesting

perl5Packages.TaskPlack

perl5Packages.TaskTestRunAllPlugins

perl5Packages.TaskWeaken

perl5Packages.Tcl

perl5Packages.TclpTk

perl5Packages.TemplateGD

perl5Packages.TemplatePluginAutoformat

perl5Packages.TemplatePluginClass

perl5Packages.TemplatePluginIOAll

perl5Packages.TemplatePluginJSONEscape

perl5Packages.TemplatePluginJavaScript

perl5Packages.TemplateTimer

perl5Packages.TemplateTiny

perl5Packages.TemplateToolkit

perl5Packages.TermAnimation

perl5Packages.TermEncoding

perl5Packages.TermProgressBar

perl5Packages.TermProgressBarQuiet

perl5Packages.TermProgressBarSimple

perl5Packages.TermReadKey

perl5Packages.TermReadLineGnu

perl5Packages.TermReadLineTTYtter

perl5Packages.TermReadPassword

perl5Packages.TermShell

perl5Packages.TermShellUI

perl5Packages.TermSizeAny

perl5Packages.TermSizePerl # PR https://github.com/NixOS/nixpkgs/pull/577888

perl5Packages.TermSk

perl5Packages.TermTable

perl5Packages.TermUI

perl5Packages.TermVT102

perl5Packages.TermVT102Boundless

perl5Packages.Test2Harness

perl5Packages.Test2PluginMemUsage

perl5Packages.Test2PluginNoWarnings

perl5Packages.Test2PluginUUID

perl5Packages.Test2Suite

perl5Packages.Test2ToolsFFI

perl5Packages.Test2ToolsMemoryCycle

perl5Packages.TestAbortable

perl5Packages.TestAggregate # Marked as broken

perl5Packages.TestArchiveLibarchive

perl5Packages.TestAssert

perl5Packages.TestAssertions

perl5Packages.TestBase

perl5Packages.TestBits

perl5Packages.TestCPANMeta

perl5Packages.TestCPANMetaJSON

perl5Packages.TestCheckDeps

perl5Packages.TestClass

perl5Packages.TestClassMost

perl5Packages.TestCleanNamespaces

perl5Packages.TestCmd

perl5Packages.TestCommand

perl5Packages.TestCompile

perl5Packages.TestDataSplit

perl5Packages.TestDeep

perl5Packages.TestDeepJSON

perl5Packages.TestDeepType

perl5Packages.TestDiagINC

perl5Packages.TestDifferences

perl5Packages.TestDir

perl5Packages.TestDistManifest

perl5Packages.TestEOL

perl5Packages.TestException

perl5Packages.TestExit

perl5Packages.TestExpect

perl5Packages.TestFailWarnings

perl5Packages.TestFakeHTTPD

perl5Packages.TestFatal

perl5Packages.TestFile

perl5Packages.TestFileContents

perl5Packages.TestFileShareDir

perl5Packages.TestFilename

perl5Packages.TestFork

perl5Packages.TestFutureIOImpl

perl5Packages.TestHTTPServerSimple

perl5Packages.TestHarnessStraps

perl5Packages.TestHexDifferences

perl5Packages.TestHexString

perl5Packages.TestIdentity

perl5Packages.TestInDistDir

perl5Packages.TestInter

perl5Packages.TestJSON

perl5Packages.TestKwalitee

perl5Packages.TestLWPUserAgent

perl5Packages.TestLeakTrace

perl5Packages.TestLectroTest

perl5Packages.TestLoadAllModules

perl5Packages.TestLongString

perl5Packages.TestManifest

perl5Packages.TestMemoryCycle

perl5Packages.TestMemoryGrowth

perl5Packages.TestMetricsAny

perl5Packages.TestMinimumVersion

perl5Packages.TestMockClass

perl5Packages.TestMockGuard

perl5Packages.TestMockHTTPTiny

perl5Packages.TestMockModule

perl5Packages.TestMockObject

perl5Packages.TestMockTime

perl5Packages.TestMockTimeHiRes

perl5Packages.TestMojibake

perl5Packages.TestMoose

perl5Packages.TestMoreUTF8

perl5Packages.TestMost

perl5Packages.TestNeeds

perl5Packages.TestNoTabs

perl5Packages.TestNoWarnings

perl5Packages.TestNumberDelta

perl5Packages.TestObject

perl5Packages.TestOutput

perl5Packages.TestPAUSEPermissions

perl5Packages.TestPerlCritic

perl5Packages.TestPerlTidy

perl5Packages.TestPod

perl5Packages.TestPodCoverage

perl5Packages.TestPodLinkCheck

perl5Packages.TestPodNo404s

perl5Packages.TestPortabilityFiles

perl5Packages.TestPostgreSQL

perl5Packages.TestRefcount

perl5Packages.TestRequires

perl5Packages.TestRequiresGit

perl5Packages.TestRequiresInternet

perl5Packages.TestRoo

perl5Packages.TestRoutine

perl5Packages.TestRun

perl5Packages.TestRunCmdLine

perl5Packages.TestRunPluginAlternateInterpreters

perl5Packages.TestRunPluginBreakOnFailure

perl5Packages.TestRunPluginColorFileVerdicts

perl5Packages.TestRunPluginColorSummary

perl5Packages.TestRunPluginTrimDisplayedFilenames

perl5Packages.TestRunValgrind

perl5Packages.TestScript

perl5Packages.TestScriptRun

perl5Packages.TestSharedFork

perl5Packages.TestSnapshot

perl5Packages.TestSpec

perl5Packages.TestStrict

perl5Packages.TestSubCalls

perl5Packages.TestSynopsis

perl5Packages.TestTCP

perl5Packages.TestTableDriven

perl5Packages.TestTempDirTiny

perl5Packages.TestTime

perl5Packages.TestToolbox

perl5Packages.TestTrailingSpace

perl5Packages.TestTrap

perl5Packages.TestUNIXSock

perl5Packages.TestUnitLite

perl5Packages.TestUseAllModules

perl5Packages.TestValgrind

perl5Packages.TestVars

perl5Packages.TestVersion

perl5Packages.TestWWWMechanize

perl5Packages.TestWWWMechanizeCGI

perl5Packages.TestWWWMechanizeCatalyst

perl5Packages.TestWWWMechanizePSGI

perl5Packages.TestWarn

perl5Packages.TestWarnings

perl5Packages.TestWeaken

perl5Packages.TestWithoutModule

perl5Packages.TestXPath

perl5Packages.TestYAML

perl5Packages.Testmysqld

perl5Packages.Testutf8

perl5Packages.TextAligner

perl5Packages.TextAspell

perl5Packages.TextAutoformat

perl5Packages.TextBalanced

perl5Packages.TextBibTeX

perl5Packages.TextBrew

perl5Packages.TextCSV

perl5Packages.TextCSVEncoded

perl5Packages.TextCSV_XS

perl5Packages.TextCharWidth

perl5Packages.TextDiff

perl5Packages.TextDiffFormattedHTML

perl5Packages.TextFormat

perl5Packages.TextFuzzy

perl5Packages.TextGerman

perl5Packages.TextGlob

perl5Packages.TextHogan

perl5Packages.TextIconv

perl5Packages.TextLayout

perl5Packages.TextLevenshteinXS

perl5Packages.TextLorem

perl5Packages.TextMarkdown

perl5Packages.TextMarkdownHoedown

perl5Packages.TextMicroTemplate

perl5Packages.TextMultiMarkdown

perl5Packages.TextNSP

perl5Packages.TextPDF

perl5Packages.TextParsewords

perl5Packages.TextPasswordPronounceable

perl5Packages.TextPatch

perl5Packages.TextQuoted

perl5Packages.TextRecordParser

perl5Packages.TextReflow

perl5Packages.TextReform

perl5Packages.TextRoman

perl5Packages.TextSimpleTable

perl5Packages.TextSoundex

perl5Packages.TextSprintfNamed

perl5Packages.TextTable

perl5Packages.TextTabularDisplay

perl5Packages.TextTemplate

perl5Packages.TextTrim

perl5Packages.TextUnaccent

perl5Packages.TextUnidecode

perl5Packages.TextWikiFormat

perl5Packages.TextWordDiff

perl5Packages.TextWrapI18N

perl5Packages.TextWrapper

perl5Packages.TextvFileasData

perl5Packages.Throwable

perl5Packages.TieCacheLRU

perl5Packages.TieCacheLRUExpires

perl5Packages.TieCycle

perl5Packages.TieEncryptedHash

perl5Packages.TieFile

perl5Packages.TieHandleOffset

perl5Packages.TieHashIndexed

perl5Packages.TieHashMethod

perl5Packages.TieIxHash

perl5Packages.TieRefHash

perl5Packages.TieRegexpHash

perl5Packages.TieSimple

perl5Packages.TieSub

perl5Packages.TieToObject

perl5Packages.TimeDate

perl5Packages.TimeDuration

perl5Packages.TimeDurationParse

perl5Packages.TimeLocal

perl5Packages.TimeMoment

perl5Packages.TimeOut

perl5Packages.TimeParseDate

perl5Packages.TimePeriod

perl5Packages.TimePiece

perl5Packages.Tirex

perl5Packages.Tk

perl5Packages.TkToolBar

perl5Packages.TreeDAGNode

perl5Packages.TreeSimple

perl5Packages.TreeSimpleVisitorFactory

perl5Packages.TryTiny

perl5Packages.TryTinyByClass

perl5Packages.Twiggy

perl5Packages.TypeTiny

perl5Packages.TypeTinyXS

perl5Packages.TypesSerialiser

perl5Packages.UNIVERSALcan

perl5Packages.UNIVERSALisa

perl5Packages.UNIVERSALrequire

perl5Packages.URI

perl5Packages.URIEscapeXS

perl5Packages.URIFind

perl5Packages.URIFromHash

perl5Packages.URIIMAP

perl5Packages.URINested

perl5Packages.URISmartURI

perl5Packages.URITemplate

perl5Packages.URIcpan

perl5Packages.URIdb

perl5Packages.UUID4Tiny

perl5Packages.UUIDTiny

perl5Packages.UUIDURandom

perl5Packages.UnicodeCaseFold

perl5Packages.UnicodeCheckUTF8

perl5Packages.UnicodeLineBreak

perl5Packages.UnicodeString

perl5Packages.UnicodeStringprep

perl5Packages.UnicodeUTF8

perl5Packages.UnixGetrusage

perl5Packages.UriGoogleChart

perl5Packages.UserIdentity

perl5Packages.VMEC2

perl5Packages.VMEC2SecurityCredentialCache

perl5Packages.VariableMagic

perl5Packages.Version

perl5Packages.W3CLinkChecker

perl5Packages.WWWCurl

perl5Packages.WWWFormUrlEncoded

perl5Packages.WWWMechanize

perl5Packages.WWWMechanizeCGI

perl5Packages.WWWRobotRules

perl5Packages.WWWTwilioAPI

perl5Packages.WWWYoutubeViewer

perl5Packages.Want

perl5Packages.WebMachine

perl5Packages.WebScraper

perl5Packages.WebServiceLinode

perl5Packages.WebServiceValidatorHTMLW3C

perl5Packages.Win32ShellQuote

perl5Packages.Workflow

perl5Packages.Wx # PR https://github.com/NixOS/nixpkgs/pull/577908

perl5Packages.WxGLCanvas

perl5Packages.X11GUITest

perl5Packages.X11IdleTime

perl5Packages.X11Protocol

perl5Packages.X11ProtocolOther

perl5Packages.X11XCB

perl5Packages.XMLCanonicalizeXML

perl5Packages.XMLDOM

perl5Packages.XMLDescent

perl5Packages.XMLEncoding

perl5Packages.XMLEntities

perl5Packages.XMLFeedPP

perl5Packages.XMLFilterBufferText

perl5Packages.XMLFilterSort

perl5Packages.XMLFilterXInclude

perl5Packages.XMLGrove

perl5Packages.XMLHandlerYAWriter

perl5Packages.XMLLibXML

perl5Packages.XMLLibXMLSimple

perl5Packages.XMLLibXSLT

perl5Packages.XMLMini

perl5Packages.XMLNamespaceSupport

perl5Packages.XMLParser

perl5Packages.XMLParserLite

perl5Packages.XMLRPCLite

perl5Packages.XMLRSS

perl5Packages.XMLRegExp

perl5Packages.XMLRules

perl5Packages.XMLSAX

perl5Packages.XMLSAXBase

perl5Packages.XMLSAXExpat

perl5Packages.XMLSAXWriter

perl5Packages.XMLSemanticDiff

perl5Packages.XMLSimple

perl5Packages.XMLTokeParser

perl5Packages.XMLTreePP

perl5Packages.XMLTwig

perl5Packages.XMLValidatorSchema

perl5Packages.XMLWriter

perl5Packages.XMLXPath

perl5Packages.XMLXPathEngine

perl5Packages.XSObjectMagic

perl5Packages.XSParseKeyword

perl5Packages.XSParseSublike

perl5Packages.XXX

perl5Packages.Xapian

perl5Packages.YAML

perl5Packages.YAMLLibYAML

perl5Packages.YAMLOld

perl5Packages.YAMLPP

perl5Packages.YAMLSyck

perl5Packages.YAMLTiny

perl5Packages.Yancy

perl5Packages.ZonemasterCLI

perl5Packages.ZonemasterEngine

perl5Packages.ZonemasterLDNS

perl5Packages.ack

perl5Packages.aliased

perl5Packages.asa

perl5Packages.autobox

perl5Packages.autovivification

perl5Packages.boolean

perl5Packages.cam_pdf

perl5Packages.capitalization

perl5Packages.commonsense

perl5Packages.constant-defer

perl5Packages.constantboolean

perl5Packages.constantdefer

perl5Packages.curry

perl5Packages.enum

perl5Packages.gotofile

perl5Packages.grepmail

perl5Packages.iCalParser

perl5Packages.libapreq2

perl5Packages.libintl-perl

perl5Packages.libintl_perl

perl5Packages.libintlperl

perl5Packages.libnet

perl5Packages.librelative

perl5Packages.libwwwperl

perl5Packages.libxml_perl

perl5Packages.locallib

perl5Packages.maatkit

perl5Packages.meta

perl5Packages.mimeConstruct

perl5Packages.mod_perl2

perl5Packages.namespaceautoclean

perl5Packages.namespaceclean

perl5Packages.nsdiff

perl5Packages.pacup

perl5Packages.perl

perl5Packages.perlldap

perl5Packages.podlators

perl5Packages.podlinkcheck

perl5Packages.prefork

perl5Packages.strictures

perl5Packages.strip-nondeterminism

perl5Packages.syntax

perl5Packages.version

perl5Packages.vidir

rxvt-unicode-plugins.bidi

awstats # CA: self-referential paths

biber-for-tectonic

biber-ms

biber

clamtk # CA: self-referential paths

convos # PR https://github.com/NixOS/nixpkgs/pull/577262

cope # PR https://github.com/NixOS/nixpkgs/pull/577542

ddclient # PR - https://github.com/NixOS/nixpkgs/pull/577267 merged

debsigs

egypt

fbmenugen # CA: self-referential paths

feedgnuplot # PR https://github.com/NixOS/nixpkgs/pull/577547

file-rename

foomatic-db-engine

fusioninventory-agent

get_iplayer

glpi-agent

graph-easy

gscan2pdf # PR https://github.com/NixOS/nixpkgs/pull/577266 merged

ham

ninka

ocsinventory-agent

pflogsumm

pgformatter

pgtop

pipe-viewer

ps2eps

rename

rex # PR https://github.com/NixOS/nixpkgs/pull/577269

shelldap

slimserver

spamassassin # PR https://github.com/NixOS/nixpkgs/pull/577552

vep # Unfree

wakeonlan

x2goserver.passthru.x2go-perl

# z88dk # internal packages checked

# znapzend # internal packages checked

public-inbox

pgbadger
```
[!] Broken packages before:
  perl5Packages.ApacheDB # Marked as broken
  perl5Packages.BioBigFile # Unfree
  perl5Packages.BoostGeometryUtils # Broken
  perl5Packages.DBDOracle # Unfree
  perl5Packages.MacPasteboard # Unsupported system <-- needs eyes from a Darwin user
  perl5Packages.MacSysProfile # Unsupported system <-- needs eyes from a Darwin user
  perl5Packages.MathCalcParser # Marked as broken
  perl5Packages.TestAggregate # Marked as broken
  vep # Unfree
[✗] Broken packages after:
[✗] Different CA hashes for the outputs:
  perl5Packages.EncodeHanExtra # CA: self-referential paths
  perl5Packages.ForksSuper # CA: not reproducible https://github.com/NixOS/nixpkgs/issues/577957
  perl5Packages.InlineJava # CA: not reproducible https://github.com/NixOS/nixpkgs/issues/577871
  perl5Packages.MathPari # CA: not reproducible https://github.com/NixOS/nixpkgs/issues/577880/
  awstats # CA: self-referential paths
  awstats # CA: self-referential paths
  clamtk # CA: self-referential paths
  fbmenugen # CA: self-referential paths
```
